namespace DLPT;

public static class DbConnectionManager
{
    // Connection string templates. Use string.Format(template, userId, password)
    public static string CN1 = "Server=CN1_SERVER; Database=QLVT_CN1; User Id={0}; Password={1}";
    public static string CN2 = "Server=CN2_SERVER; Database=QLVT_CN2; User Id={0}; Password={1}";
    public static string Server3 = "Server=SERVER3; Database=QLVT_SERVER3; User Id={0}; Password={1}";
}

