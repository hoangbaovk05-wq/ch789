package murach.data;

import java.io.*;
import java.util.*;

import murach.model.User;

public class UserIO {

    public static boolean add(User user, String filepath) {
        try (PrintWriter out = new PrintWriter(new FileWriter(filepath, true))) {
            out.println(user.getEmail() + "|"
                    + user.getFirstName() + "|"
                    + user.getLastName());
            return true;
        } catch (IOException e) {
            System.err.println(e);
            return false;
        }
    }

    public static User getUser(String email, String filepath) {
        User user = new User();
        try (BufferedReader in = new BufferedReader(new FileReader(filepath))) {
            String line = in.readLine();
            while (line != null) {
                StringTokenizer t = new StringTokenizer(line, "|");
                if (t.countTokens() >= 3) {
                    String token = t.nextToken();
                    if (token.equalsIgnoreCase(email)) {
                        user.setEmail(email);
                        user.setFirstName(t.nextToken());
                        user.setLastName(t.nextToken());
                    }
                }
                line = in.readLine();
            }
        } catch (IOException e) {
            System.err.println(e);
            return null;
        }
        return user;
    }

    public static ArrayList<User> getUsers(String filepath) {
        ArrayList<User> users = new ArrayList<>();
        try (BufferedReader in = new BufferedReader(new FileReader(filepath))) {
            String line = in.readLine();
            while (line != null) {
                StringTokenizer t = new StringTokenizer(line, "|");
                if (t.countTokens() >= 3) {
                    String email = t.nextToken();
                    String firstName = t.nextToken();
                    String lastName = t.nextToken();
                    users.add(new User(firstName, lastName, email));
                }
                line = in.readLine();
            }
        } catch (IOException e) {
            System.err.println(e);
        }
        return users;
    }
}
