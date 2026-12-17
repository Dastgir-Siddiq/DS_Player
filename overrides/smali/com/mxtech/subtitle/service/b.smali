.class public Lcom/mxtech/subtitle/service/b;
.super Lcom/mxtech/subtitle/service/SubtitleService;
.source "OpenSubtitles.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mxtech/subtitle/service/b$e;,
        Lcom/mxtech/subtitle/service/b$d;,
        Lcom/mxtech/subtitle/service/b$f;
    }
.end annotation


# static fields
.field public static final c:I

.field public static final d:Ljava/net/URL;

.field public static e:Ljava/util/concurrent/ScheduledExecutorService; = null

.field public static f:Z = false

.field public static g:Ljava/lang/String; = null

.field public static h:Ljava/lang/String; = null

.field public static i:J = 0x0L

.field public static j:I = -0x1

.field public static k:I

.field public static l:Lcom/mxtech/subtitle/service/b$c;


# instance fields
.field public a:Lcom/mxtech/subtitle/service/b$d;

.field public b:Lcom/mxtech/subtitle/service/b$f;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1
    :try_start_0
    new-instance v0, Ljava/net/URL;

    .line 2
    .line 3
    const-string v1, "https://api.opensubtitles.org/xml-rpc"

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    sput-object v0, Lcom/mxtech/subtitle/service/b;->d:Ljava/net/URL;
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_0

    .line 9
    .line 10
    goto :goto_0

    .line 11
    :catch_0
    move-exception v0

    .line 12
    const-string v1, "MX.OpenSubtitles"

    .line 13
    .line 14
    const-string v2, ""

    .line 15
    .line 16
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 17
    .line 18
    .line 19
    :goto_0
    const/16 v0, 0x1f7

    .line 20
    .line 21
    sput v0, Lcom/mxtech/subtitle/service/b;->c:I

    .line 22
    .line 23
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/mxtech/subtitle/service/SubtitleService;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static C()Z
    .locals 7

    .line 1
    const/4 v0, 0x0

    .line 2
    const/4 v1, 0x1

    .line 3
    sget-object v2, Lcom/mxtech/subtitle/service/b;->h:Ljava/lang/String;

    .line 4
    .line 5
    const/4 v3, 0x0

    .line 6
    const/4 v4, 0x2

    .line 7
    if-eqz v2, :cond_0

    .line 8
    .line 9
    const-string v5, "LogOut"

    .line 10
    .line 11
    new-array v6, v1, [Ljava/lang/Object;

    .line 12
    .line 13
    aput-object v2, v6, v0

    .line 14
    .line 15
    invoke-static {v4, v5, v6}, Lcom/mxtech/subtitle/service/b;->j(ILjava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    sput-object v3, Lcom/mxtech/subtitle/service/b;->h:Ljava/lang/String;

    .line 19
    .line 20
    :cond_0
    sget-object v2, Lcom/mxtech/subtitle/service/b;->g:Ljava/lang/String;

    .line 21
    .line 22
    if-nez v2, :cond_9

    .line 23
    .line 24
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    .line 25
    .line 26
    .line 27
    move-result-object v2

    .line 28
    invoke-virtual {v2}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object v2

    .line 32
    sget-object v5, LFT;->a:LFT$a;

    .line 33
    .line 34
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 35
    .line 36
    .line 37
    const-string v5, "in"

    .line 38
    .line 39
    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 40
    .line 41
    .line 42
    move-result v5

    .line 43
    if-nez v5, :cond_2

    .line 44
    .line 45
    const-string v5, "iw"

    .line 46
    .line 47
    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 48
    .line 49
    .line 50
    move-result v5

    .line 51
    if-nez v5, :cond_1

    .line 52
    .line 53
    goto :goto_0

    .line 54
    :cond_1
    const-string v2, "he"

    .line 55
    .line 56
    goto :goto_0

    .line 57
    :cond_2
    const-string v2, "id"

    .line 58
    .line 59
    :goto_0
    sget-object v5, LlV;->A:LM90;

    .line 60
    .line 61
    iget-object v5, v5, LM90;->d:Landroid/content/SharedPreferences;

    .line 62
    .line 63
    const-string v6, ".cr.os"

    .line 64
    .line 65
    invoke-interface {v5, v6, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 66
    .line 67
    .line 68
    move-result-object v3

    .line 69
    if-eqz v3, :cond_3

    .line 70
    .line 71
    invoke-static {v3}, LZB0;->a(Ljava/lang/String;)LZB0$a;

    .line 72
    .line 73
    .line 74
    move-result-object v3

    .line 75
    if-eqz v3, :cond_3

    .line 76
    .line 77
    iget-object v5, v3, LZB0$a;->a:Ljava/lang/String;

    .line 78
    .line 79
    iget-object v3, v3, LZB0$a;->b:Ljava/lang/String;

    .line 80
    .line 81
    goto :goto_1

    .line 82
    :cond_3
    const-string v5, ""

    .line 83
    .line 84
    move-object v3, v5

    .line 85
    :goto_1
    const/4 v6, 0x4

    .line 86
    new-array v6, v6, [Ljava/lang/Object;

    .line 87
    .line 88
    aput-object v5, v6, v0

    .line 89
    .line 90
    aput-object v3, v6, v1

    .line 91
    .line 92
    aput-object v2, v6, v4

    .line 93
    .line 94
    const-string v2, "MX Player v1"

    .line 95
    .line 96
    const/4 v3, 0x3

    .line 97
    aput-object v2, v6, v3

    .line 98
    .line 99
    const-string v2, "LogIn"

    .line 100
    .line 101
    invoke-static {v4, v2, v6}, Lcom/mxtech/subtitle/service/b;->j(ILjava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 102
    .line 103
    .line 104
    move-result-object v2

    .line 105
    instance-of v3, v2, Ljava/util/Map;

    .line 106
    .line 107
    if-nez v3, :cond_4

    .line 108
    .line 109
    return v0

    .line 110
    :cond_4
    check-cast v2, Ljava/util/Map;

    .line 111
    .line 112
    invoke-static {v2}, Lcom/mxtech/subtitle/service/b;->l(Ljava/util/Map;)Z

    .line 113
    .line 114
    .line 115
    move-result v3

    .line 116
    if-nez v3, :cond_5

    .line 117
    .line 118
    return v0

    .line 119
    :cond_5
    const-string v3, "token"

    .line 120
    .line 121
    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 122
    .line 123
    .line 124
    move-result-object v2

    .line 125
    check-cast v2, Ljava/lang/String;

    .line 126
    .line 127
    sput-object v2, Lcom/mxtech/subtitle/service/b;->g:Ljava/lang/String;

    .line 128
    .line 129
    if-nez v2, :cond_6

    .line 130
    .line 131
    return v0

    .line 132
    :cond_6
    sget-object v0, Lcom/mxtech/subtitle/service/b;->e:Ljava/util/concurrent/ScheduledExecutorService;

    .line 133
    .line 134
    if-nez v0, :cond_7

    .line 135
    .line 136
    new-instance v0, Lcom/mxtech/subtitle/service/b$a;

    .line 137
    .line 138
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 139
    .line 140
    .line 141
    invoke-static {v1, v0}, Ljava/util/concurrent/Executors;->newScheduledThreadPool(ILjava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ScheduledExecutorService;

    .line 142
    .line 143
    .line 144
    move-result-object v0

    .line 145
    sput-object v0, Lcom/mxtech/subtitle/service/b;->e:Ljava/util/concurrent/ScheduledExecutorService;

    .line 146
    .line 147
    instance-of v2, v0, Ljava/util/concurrent/ThreadPoolExecutor;

    .line 148
    .line 149
    if-eqz v2, :cond_7

    .line 150
    .line 151
    check-cast v0, Ljava/util/concurrent/ThreadPoolExecutor;

    .line 152
    .line 153
    const-wide/16 v2, 0x1

    .line 154
    .line 155
    sget-object v4, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 156
    .line 157
    invoke-virtual {v0, v2, v3, v4}, Ljava/util/concurrent/ThreadPoolExecutor;->setKeepAliveTime(JLjava/util/concurrent/TimeUnit;)V

    .line 158
    .line 159
    .line 160
    invoke-virtual {v0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V

    .line 161
    .line 162
    .line 163
    :cond_7
    sget-boolean v0, Lcom/mxtech/subtitle/service/b;->f:Z

    .line 164
    .line 165
    if-nez v0, :cond_8

    .line 166
    .line 167
    sget-object v0, Lcom/mxtech/subtitle/service/b;->e:Ljava/util/concurrent/ScheduledExecutorService;

    .line 168
    .line 169
    new-instance v2, Lcom/mxtech/subtitle/service/b$b;

    .line 170
    .line 171
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 172
    .line 173
    .line 174
    const-wide/32 v3, 0xcd140

    .line 175
    .line 176
    .line 177
    sget-object v5, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 178
    .line 179
    invoke-interface {v0, v2, v3, v4, v5}, Ljava/util/concurrent/ScheduledExecutorService;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    .line 180
    .line 181
    .line 182
    sput-boolean v1, Lcom/mxtech/subtitle/service/b;->f:Z

    .line 183
    .line 184
    :cond_8
    sget-object v0, Lcom/mxtech/subtitle/service/b;->l:Lcom/mxtech/subtitle/service/b$c;

    .line 185
    .line 186
    if-nez v0, :cond_9

    .line 187
    .line 188
    new-instance v0, Lcom/mxtech/subtitle/service/b$c;

    .line 189
    .line 190
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 191
    .line 192
    .line 193
    sput-object v0, Lcom/mxtech/subtitle/service/b;->l:Lcom/mxtech/subtitle/service/b$c;

    .line 194
    .line 195
    sget-object v0, LlV;->A:LM90;

    .line 196
    .line 197
    sget-object v2, Lcom/mxtech/subtitle/service/b;->l:Lcom/mxtech/subtitle/service/b$c;

    .line 198
    .line 199
    invoke-virtual {v0, v2}, LM90;->d(LM90$a;)V

    .line 200
    .line 201
    .line 202
    :cond_9
    return v1
.end method

.method public static D(Ljava/lang/String;)Ljava/util/Locale;
    .locals 4

    .line 1
    const/4 v0, 0x2

    .line 2
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 3
    .line 4
    .line 5
    move-result v1

    .line 6
    if-eqz v1, :cond_0

    .line 7
    .line 8
    const/4 p0, 0x0

    .line 9
    return-object p0

    .line 10
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 11
    .line 12
    .line 13
    const-string v1, "zh"

    .line 14
    .line 15
    const/4 v2, -0x1

    .line 16
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    .line 17
    .line 18
    .line 19
    move-result v3

    .line 20
    sparse-switch v3, :sswitch_data_0

    .line 21
    .line 22
    .line 23
    goto :goto_0

    .line 24
    :sswitch_0
    const-string v3, "chinese"

    .line 25
    .line 26
    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 27
    .line 28
    .line 29
    move-result v3

    .line 30
    if-nez v3, :cond_1

    .line 31
    .line 32
    goto :goto_0

    .line 33
    :cond_1
    const/4 v2, 0x4

    .line 34
    goto :goto_0

    .line 35
    :sswitch_1
    const-string v3, "zht"

    .line 36
    .line 37
    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 38
    .line 39
    .line 40
    move-result v3

    .line 41
    if-nez v3, :cond_2

    .line 42
    .line 43
    goto :goto_0

    .line 44
    :cond_2
    const/4 v2, 0x3

    .line 45
    goto :goto_0

    .line 46
    :sswitch_2
    const-string v3, "zhe"

    .line 47
    .line 48
    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 49
    .line 50
    .line 51
    move-result v3

    .line 52
    if-nez v3, :cond_3

    .line 53
    .line 54
    goto :goto_0

    .line 55
    :cond_3
    const/4 v2, 0x2

    .line 56
    goto :goto_0

    .line 57
    :sswitch_3
    const-string v3, "pob"

    .line 58
    .line 59
    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 60
    .line 61
    .line 62
    move-result v3

    .line 63
    if-nez v3, :cond_4

    .line 64
    .line 65
    goto :goto_0

    .line 66
    :cond_4
    const/4 v2, 0x1

    .line 67
    goto :goto_0

    .line 68
    :sswitch_4
    const-string v3, "chi"

    .line 69
    .line 70
    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 71
    .line 72
    .line 73
    move-result v3

    .line 74
    if-nez v3, :cond_5

    .line 75
    .line 76
    goto :goto_0

    .line 77
    :cond_5
    const/4 v2, 0x0

    .line 78
    :goto_0
    packed-switch v2, :pswitch_data_0

    .line 79
    .line 80
    .line 81
    invoke-static {v0, p0}, LFT;->d(ILjava/lang/String;)Ljava/util/Locale;

    .line 82
    .line 83
    .line 84
    move-result-object p0

    .line 85
    return-object p0

    .line 86
    :pswitch_0
    const-string v0, "Unexpected language code - "

    .line 87
    .line 88
    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 89
    .line 90
    .line 91
    move-result-object p0

    .line 92
    const-string v0, "MX.OpenSubtitles"

    .line 93
    .line 94
    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 95
    .line 96
    .line 97
    goto :goto_1

    .line 98
    :pswitch_1
    new-instance p0, Ljava/util/Locale;

    .line 99
    .line 100
    const-string v0, "TW"

    .line 101
    .line 102
    invoke-direct {p0, v1, v0}, Ljava/util/Locale;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 103
    .line 104
    .line 105
    return-object p0

    .line 106
    :goto_1
    :pswitch_2
    new-instance p0, Ljava/util/Locale;

    .line 107
    .line 108
    invoke-direct {p0, v1}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    .line 109
    .line 110
    .line 111
    return-object p0

    .line 112
    :pswitch_3
    new-instance p0, Ljava/util/Locale;

    .line 113
    .line 114
    const-string v0, "pt"

    .line 115
    .line 116
    const-string v1, "BR"

    .line 117
    .line 118
    invoke-direct {p0, v0, v1}, Ljava/util/Locale;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 119
    .line 120
    .line 121
    return-object p0

    .line 122
    :pswitch_4
    new-instance p0, Ljava/util/Locale;

    .line 123
    .line 124
    const-string v0, "CN"

    .line 125
    .line 126
    invoke-direct {p0, v1, v0}, Ljava/util/Locale;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 127
    .line 128
    .line 129
    return-object p0

    .line 130
    nop

    .line 131
    :sswitch_data_0
    .sparse-switch
        0x180a4 -> :sswitch_4
        0x1b243 -> :sswitch_3
        0x1d6f7 -> :sswitch_2
        0x1d706 -> :sswitch_1
        0x2c7c18ed -> :sswitch_0
    .end sparse-switch

    .line 132
    .line 133
    .line 134
    .line 135
    .line 136
    .line 137
    .line 138
    .line 139
    .line 140
    .line 141
    .line 142
    .line 143
    .line 144
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static i()Ljava/util/HashMap;
    .locals 3

    .line 1
    new-instance v0, Ljava/util/HashMap;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 4
    .line 5
    .line 6
    const-string v1, "User-Agent"

    .line 7
    .line 8
    const-string v2, "MX Player v1"

    .line 9
    .line 10
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    sget-object v1, Lcom/mxtech/subtitle/service/b;->g:Ljava/lang/String;

    .line 14
    .line 15
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 16
    .line 17
    .line 18
    move-result v1

    .line 19
    if-nez v1, :cond_0

    .line 20
    .line 21
    sget-object v1, Lcom/mxtech/subtitle/service/b;->g:Ljava/lang/String;

    .line 22
    .line 23
    invoke-static {v1}, Ll60;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object v1

    .line 27
    const-string v2, "Authorization"

    .line 28
    .line 29
    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 30
    .line 31
    .line 32
    :cond_0
    return-object v0
.end method

.method public static varargs j(ILjava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    .line 1
    const-string v0, ""

    .line 2
    .line 3
    const-string v1, "MX.OpenSubtitles"

    .line 4
    .line 5
    const-string v2, "Retry RPC call since numRetry is "

    .line 6
    .line 7
    new-instance v3, LdH0;

    .line 8
    .line 9
    sget-object v4, Lcom/mxtech/subtitle/service/b;->d:Ljava/net/URL;

    .line 10
    .line 11
    invoke-direct {v3, v4}, LdH0;-><init>(Ljava/net/URL;)V

    .line 12
    .line 13
    .line 14
    const-string v4, "MX Player v1"

    .line 15
    .line 16
    const-string v5, "User-Agent"

    .line 17
    .line 18
    iget-object v6, v3, LdH0;->d:Ljava/net/HttpURLConnection;

    .line 19
    .line 20
    invoke-virtual {v6, v5, v4}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 21
    .line 22
    .line 23
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    .line 24
    .line 25
    .line 26
    move-result-object v4

    .line 27
    sget-object v5, LFT;->a:LFT$a;

    .line 28
    .line 29
    invoke-virtual {v4}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object v5

    .line 33
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 34
    .line 35
    .line 36
    const-string v7, "in"

    .line 37
    .line 38
    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 39
    .line 40
    .line 41
    move-result v7

    .line 42
    if-nez v7, :cond_1

    .line 43
    .line 44
    const-string v7, "iw"

    .line 45
    .line 46
    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 47
    .line 48
    .line 49
    move-result v7

    .line 50
    if-nez v7, :cond_0

    .line 51
    .line 52
    goto :goto_0

    .line 53
    :cond_0
    const-string v5, "he"

    .line 54
    .line 55
    goto :goto_0

    .line 56
    :cond_1
    const-string v5, "id"

    .line 57
    .line 58
    :goto_0
    invoke-virtual {v4}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    .line 59
    .line 60
    .line 61
    move-result-object v4

    .line 62
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    .line 63
    .line 64
    .line 65
    move-result v7

    .line 66
    if-lez v7, :cond_2

    .line 67
    .line 68
    new-instance v7, Ljava/lang/StringBuilder;

    .line 69
    .line 70
    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 71
    .line 72
    .line 73
    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 74
    .line 75
    .line 76
    const/16 v5, 0x2d

    .line 77
    .line 78
    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 79
    .line 80
    .line 81
    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 82
    .line 83
    .line 84
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 85
    .line 86
    .line 87
    move-result-object v5

    .line 88
    :cond_2
    const-string v4, "Accept-Language"

    .line 89
    .line 90
    invoke-virtual {v6, v4, v5}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 91
    .line 92
    .line 93
    const/4 v4, 0x1

    .line 94
    iput-boolean v4, v3, LdH0;->f:Z

    .line 95
    .line 96
    const/4 v5, -0x1

    .line 97
    :try_start_0
    sput v5, Lcom/mxtech/subtitle/service/b;->j:I

    .line 98
    .line 99
    const/4 v5, 0x0

    .line 100
    sput v5, Lcom/mxtech/subtitle/service/b;->k:I

    .line 101
    .line 102
    sget-boolean v5, LV90;->W0:Z

    .line 103
    .line 104
    if-eqz v5, :cond_3

    .line 105
    .line 106
    new-instance v5, Ljava/lang/StringBuilder;

    .line 107
    .line 108
    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 109
    .line 110
    .line 111
    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 112
    .line 113
    .line 114
    const-string v7, " -->> "

    .line 115
    .line 116
    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 117
    .line 118
    .line 119
    invoke-static {p2}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    .line 120
    .line 121
    .line 122
    move-result-object v7

    .line 123
    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 124
    .line 125
    .line 126
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 127
    .line 128
    .line 129
    move-result-object v5

    .line 130
    invoke-static {v1, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 131
    .line 132
    .line 133
    goto :goto_1

    .line 134
    :catchall_0
    move-exception p0

    .line 135
    goto/16 :goto_4

    .line 136
    .line 137
    :catch_0
    move-exception v5

    .line 138
    goto :goto_2

    .line 139
    :catch_1
    move-exception v5

    .line 140
    goto :goto_3

    .line 141
    :cond_3
    :goto_1
    invoke-virtual {v3, p1, p2}, LdH0;->a(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 142
    .line 143
    .line 144
    move-result-object v5

    .line 145
    sget-boolean v7, LV90;->W0:Z

    .line 146
    .line 147
    if-eqz v7, :cond_4

    .line 148
    .line 149
    new-instance v7, Ljava/lang/StringBuilder;

    .line 150
    .line 151
    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 152
    .line 153
    .line 154
    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 155
    .line 156
    .line 157
    const-string v8, " <<-- "

    .line 158
    .line 159
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 160
    .line 161
    .line 162
    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 163
    .line 164
    .line 165
    const-string v8, " (HTTPS response code: "

    .line 166
    .line 167
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 168
    .line 169
    .line 170
    iget v8, v3, LdH0;->c:I

    .line 171
    .line 172
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 173
    .line 174
    .line 175
    const-string v8, ")"

    .line 176
    .line 177
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 178
    .line 179
    .line 180
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 181
    .line 182
    .line 183
    move-result-object v7

    .line 184
    invoke-static {v1, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 185
    .line 186
    .line 187
    :cond_4
    iget v7, v3, LdH0;->c:I

    .line 188
    .line 189
    sput v7, Lcom/mxtech/subtitle/service/b;->k:I
    :try_end_0
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 190
    .line 191
    :try_start_1
    invoke-virtual {v6}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    .line 192
    .line 193
    .line 194
    :catch_2
    return-object v5

    .line 195
    :goto_2
    :try_start_2
    invoke-static {v1, v0, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 196
    .line 197
    .line 198
    iget v0, v3, LdH0;->c:I

    .line 199
    .line 200
    sput v0, Lcom/mxtech/subtitle/service/b;->k:I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 201
    .line 202
    if-lez p0, :cond_6

    .line 203
    .line 204
    const/16 v7, 0x1f4

    .line 205
    .line 206
    if-lt v0, v7, :cond_6

    .line 207
    .line 208
    :try_start_3
    invoke-virtual {v6}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 209
    .line 210
    .line 211
    :catch_3
    const/4 v3, 0x0

    .line 212
    :try_start_4
    sget-boolean v0, LV90;->W0:Z

    .line 213
    .line 214
    if-eqz v0, :cond_5

    .line 215
    .line 216
    new-instance v0, Ljava/lang/StringBuilder;

    .line 217
    .line 218
    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 219
    .line 220
    .line 221
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 222
    .line 223
    .line 224
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 225
    .line 226
    .line 227
    move-result-object v0

    .line 228
    invoke-static {v1, v0, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 229
    .line 230
    .line 231
    :cond_5
    sub-int/2addr p0, v4

    .line 232
    invoke-static {p0, p1, p2}, Lcom/mxtech/subtitle/service/b;->j(ILjava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 233
    .line 234
    .line 235
    move-result-object p0

    .line 236
    return-object p0

    .line 237
    :cond_6
    throw v5

    .line 238
    :goto_3
    invoke-static {v1, v0, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 239
    .line 240
    .line 241
    if-lez p0, :cond_8

    .line 242
    .line 243
    sget-boolean v0, LV90;->W0:Z

    .line 244
    .line 245
    if-eqz v0, :cond_7

    .line 246
    .line 247
    new-instance v0, Ljava/lang/StringBuilder;

    .line 248
    .line 249
    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 250
    .line 251
    .line 252
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 253
    .line 254
    .line 255
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 256
    .line 257
    .line 258
    move-result-object v0

    .line 259
    invoke-static {v1, v0, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 260
    .line 261
    .line 262
    :cond_7
    sub-int/2addr p0, v4

    .line 263
    invoke-static {p0, p1, p2}, Lcom/mxtech/subtitle/service/b;->j(ILjava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 264
    .line 265
    .line 266
    move-result-object p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 267
    :try_start_5
    invoke-virtual {v6}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_4

    .line 268
    .line 269
    .line 270
    :catch_4
    return-object p0

    .line 271
    :cond_8
    :try_start_6
    throw v5
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 272
    :goto_4
    if-eqz v3, :cond_9

    .line 273
    .line 274
    :try_start_7
    iget-object p1, v3, LdH0;->d:Ljava/net/HttpURLConnection;

    .line 275
    .line 276
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_5

    .line 277
    .line 278
    .line 279
    :catch_5
    :cond_9
    throw p0
.end method

.method public static k(Lcom/mxtech/subtitle/service/b$d;Lcom/mxtech/subtitle/service/b$f;)Z
    .locals 11

    .line 1
    const/4 v0, 0x0

    .line 2
    const/4 v1, 0x1

    .line 3
    new-instance v2, LP6;

    .line 4
    .line 5
    invoke-direct {v2, v1}, Loq0;-><init>(I)V

    .line 6
    .line 7
    .line 8
    new-instance v3, Ljava/util/HashMap;

    .line 9
    .line 10
    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 11
    .line 12
    .line 13
    invoke-virtual {p0, v3}, Lcom/mxtech/subtitle/service/b$d;->a(Ljava/util/HashMap;)V

    .line 14
    .line 15
    .line 16
    invoke-virtual {p1, v3}, Lcom/mxtech/subtitle/service/b$f;->a(Ljava/util/HashMap;)V

    .line 17
    .line 18
    .line 19
    const-string v4, "cd1"

    .line 20
    .line 21
    invoke-virtual {v2, v4, v3}, Loq0;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    const-string v3, "TryUploadSubtitles"

    .line 25
    .line 26
    new-array v4, v1, [Ljava/lang/Object;

    .line 27
    .line 28
    aput-object v2, v4, v0

    .line 29
    .line 30
    invoke-static {v1, v3, v4}, Lcom/mxtech/subtitle/service/b;->r(ILjava/lang/String;[Ljava/lang/Object;)Ljava/util/Map;

    .line 31
    .line 32
    .line 33
    move-result-object v2

    .line 34
    const-string v3, "alreadyindb"

    .line 35
    .line 36
    const-wide/16 v4, 0x0

    .line 37
    .line 38
    invoke-static {v4, v5, v2, v3}, Lcom/mxtech/subtitle/service/b;->x(JLjava/util/Map;Ljava/lang/String;)J

    .line 39
    .line 40
    .line 41
    move-result-wide v6

    .line 42
    const-wide/16 v8, 0x1

    .line 43
    .line 44
    cmp-long v3, v6, v8

    .line 45
    .line 46
    if-nez v3, :cond_0

    .line 47
    .line 48
    goto :goto_0

    .line 49
    :cond_0
    const/4 v1, 0x0

    .line 50
    :goto_0
    const-string v3, "data"

    .line 51
    .line 52
    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 53
    .line 54
    .line 55
    move-result-object v2

    .line 56
    if-eqz v2, :cond_5

    .line 57
    .line 58
    instance-of v3, v2, Ljava/lang/Boolean;

    .line 59
    .line 60
    if-eqz v3, :cond_1

    .line 61
    .line 62
    goto :goto_2

    .line 63
    :cond_1
    instance-of v3, v2, Ljava/util/Map;

    .line 64
    .line 65
    const-string v6, "IDSubtitle"

    .line 66
    .line 67
    const-string v7, "IDMovieImdb"

    .line 68
    .line 69
    if-eqz v3, :cond_2

    .line 70
    .line 71
    check-cast v2, Ljava/util/Map;

    .line 72
    .line 73
    invoke-interface {v2, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 74
    .line 75
    .line 76
    move-result-object v0

    .line 77
    invoke-interface {v2, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 78
    .line 79
    .line 80
    move-result-object v2

    .line 81
    goto :goto_1

    .line 82
    :cond_2
    instance-of v3, v2, [Ljava/lang/Object;

    .line 83
    .line 84
    if-eqz v3, :cond_3

    .line 85
    .line 86
    check-cast v2, [Ljava/lang/Object;

    .line 87
    .line 88
    array-length v3, v2

    .line 89
    if-lez v3, :cond_3

    .line 90
    .line 91
    aget-object v0, v2, v0

    .line 92
    .line 93
    check-cast v0, Ljava/util/Map;

    .line 94
    .line 95
    invoke-interface {v0, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 96
    .line 97
    .line 98
    move-result-object v2

    .line 99
    invoke-interface {v0, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 100
    .line 101
    .line 102
    move-result-object v0

    .line 103
    move-object v10, v2

    .line 104
    move-object v2, v0

    .line 105
    move-object v0, v10

    .line 106
    goto :goto_1

    .line 107
    :cond_3
    const/4 v0, 0x0

    .line 108
    move-object v2, v0

    .line 109
    :goto_1
    if-eqz v0, :cond_4

    .line 110
    .line 111
    invoke-static {v4, v5, v0}, Lcom/mxtech/subtitle/service/b;->w(JLjava/lang/Object;)J

    .line 112
    .line 113
    .line 114
    move-result-wide v6

    .line 115
    iput-wide v6, p0, Lcom/mxtech/subtitle/service/b$d;->a:J

    .line 116
    .line 117
    :cond_4
    if-eqz v2, :cond_5

    .line 118
    .line 119
    invoke-static {v4, v5, v2}, Lcom/mxtech/subtitle/service/b;->w(JLjava/lang/Object;)J

    .line 120
    .line 121
    .line 122
    move-result-wide v2

    .line 123
    iput-wide v2, p1, Lcom/mxtech/subtitle/service/b$f;->a:J

    .line 124
    .line 125
    :cond_5
    :goto_2
    return v1
.end method

.method public static l(Ljava/util/Map;)Z
    .locals 3

    .line 1
    const-string v0, "status"

    .line 2
    .line 3
    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Ljava/lang/String;

    .line 8
    .line 9
    const/4 v0, 0x0

    .line 10
    if-eqz p0, :cond_0

    .line 11
    .line 12
    sget-object v1, LH70;->a:LH70$a;

    .line 13
    .line 14
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 15
    .line 16
    .line 17
    move-result v1

    .line 18
    invoke-static {v0, v1, p0}, LH70;->b(IILjava/lang/String;)J

    .line 19
    .line 20
    .line 21
    move-result-wide v1

    .line 22
    long-to-int p0, v1

    .line 23
    sput p0, Lcom/mxtech/subtitle/service/b;->j:I

    .line 24
    .line 25
    const/16 v1, 0xc8

    .line 26
    .line 27
    if-gt v1, p0, :cond_0

    .line 28
    .line 29
    const/16 v1, 0x12c

    .line 30
    .line 31
    if-ge p0, v1, :cond_0

    .line 32
    .line 33
    const/4 v0, 0x1

    .line 34
    :cond_0
    return v0
.end method

.method public static m(JLjava/nio/ByteBuffer;Ljava/nio/ByteBuffer;)Ljava/lang/String;
    .locals 12

    .line 1
    const-string v0, "ms."

    .line 2
    .line 3
    const-string v1, "Hash calculated in "

    .line 4
    .line 5
    const-string v2, "MX.OpenSubtitles"

    .line 6
    .line 7
    sget-boolean v3, LV90;->W0:Z

    .line 8
    .line 9
    const-wide/16 v4, 0x0

    .line 10
    .line 11
    if-eqz v3, :cond_0

    .line 12
    .line 13
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    .line 14
    .line 15
    .line 16
    move-result-wide v6

    .line 17
    goto :goto_0

    .line 18
    :cond_0
    move-wide v6, v4

    .line 19
    :goto_0
    :try_start_0
    sget-object v3, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    .line 20
    .line 21
    invoke-virtual {p2, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 22
    .line 23
    .line 24
    move-result-object p2

    .line 25
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->asLongBuffer()Ljava/nio/LongBuffer;

    .line 26
    .line 27
    .line 28
    move-result-object p2

    .line 29
    move-wide v8, v4

    .line 30
    :goto_1
    invoke-virtual {p2}, Ljava/nio/Buffer;->hasRemaining()Z

    .line 31
    .line 32
    .line 33
    move-result v3

    .line 34
    if-eqz v3, :cond_1

    .line 35
    .line 36
    invoke-virtual {p2}, Ljava/nio/LongBuffer;->get()J

    .line 37
    .line 38
    .line 39
    move-result-wide v10

    .line 40
    add-long/2addr v8, v10

    .line 41
    goto :goto_1

    .line 42
    :cond_1
    sget-object p2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    .line 43
    .line 44
    invoke-virtual {p3, p2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 45
    .line 46
    .line 47
    move-result-object p2

    .line 48
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->asLongBuffer()Ljava/nio/LongBuffer;

    .line 49
    .line 50
    .line 51
    move-result-object p2

    .line 52
    :goto_2
    invoke-virtual {p2}, Ljava/nio/Buffer;->hasRemaining()Z

    .line 53
    .line 54
    .line 55
    move-result p3

    .line 56
    if-eqz p3, :cond_2

    .line 57
    .line 58
    invoke-virtual {p2}, Ljava/nio/LongBuffer;->get()J

    .line 59
    .line 60
    .line 61
    move-result-wide v10

    .line 62
    add-long/2addr v4, v10

    .line 63
    goto :goto_2

    .line 64
    :cond_2
    const-string p2, "%016x"

    .line 65
    .line 66
    add-long/2addr p0, v8

    .line 67
    add-long/2addr p0, v4

    .line 68
    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 69
    .line 70
    .line 71
    move-result-object p0

    .line 72
    const/4 p1, 0x1

    .line 73
    new-array p1, p1, [Ljava/lang/Object;

    .line 74
    .line 75
    const/4 p3, 0x0

    .line 76
    aput-object p0, p1, p3

    .line 77
    .line 78
    invoke-static {p2, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 79
    .line 80
    .line 81
    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 82
    sget-boolean p1, LV90;->W0:Z

    .line 83
    .line 84
    if-eqz p1, :cond_3

    .line 85
    .line 86
    new-instance p1, Ljava/lang/StringBuilder;

    .line 87
    .line 88
    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 89
    .line 90
    .line 91
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    .line 92
    .line 93
    .line 94
    move-result-wide p2

    .line 95
    sub-long/2addr p2, v6

    .line 96
    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 97
    .line 98
    .line 99
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 100
    .line 101
    .line 102
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 103
    .line 104
    .line 105
    move-result-object p1

    .line 106
    invoke-static {v2, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 107
    .line 108
    .line 109
    :cond_3
    return-object p0

    .line 110
    :catchall_0
    move-exception p0

    .line 111
    sget-boolean p1, LV90;->W0:Z

    .line 112
    .line 113
    if-eqz p1, :cond_4

    .line 114
    .line 115
    new-instance p1, Ljava/lang/StringBuilder;

    .line 116
    .line 117
    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 118
    .line 119
    .line 120
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    .line 121
    .line 122
    .line 123
    move-result-wide p2

    .line 124
    sub-long/2addr p2, v6

    .line 125
    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 126
    .line 127
    .line 128
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 129
    .line 130
    .line 131
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 132
    .line 133
    .line 134
    move-result-object p1

    .line 135
    invoke-static {v2, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 136
    .line 137
    .line 138
    :cond_4
    throw p0
.end method

.method public static n(Ljava/io/File;)Ljava/lang/String;
    .locals 5

    .line 1
    new-instance v0, Ljava/io/FileInputStream;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 4
    .line 5
    .line 6
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->length()J

    .line 7
    .line 8
    .line 9
    move-result-wide v1

    .line 10
    const-wide/16 v3, 0x0

    .line 11
    .line 12
    invoke-static {v0, v3, v4, v1, v2}, Lcom/mxtech/subtitle/service/b;->o(Ljava/io/FileInputStream;JJ)Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 16
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    .line 17
    .line 18
    .line 19
    return-object p0

    .line 20
    :catchall_0
    move-exception p0

    .line 21
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    .line 22
    .line 23
    .line 24
    throw p0
.end method

.method public static o(Ljava/io/FileInputStream;JJ)Ljava/lang/String;
    .locals 11

    .line 1
    :try_start_0
    invoke-virtual {p0}, Ljava/io/FileInputStream;->getChannel()Ljava/nio/channels/FileChannel;

    .line 2
    .line 3
    .line 4
    move-result-object v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 5
    const-wide/32 v0, 0x10000

    .line 6
    .line 7
    .line 8
    :try_start_1
    invoke-static {v0, v1, p3, p4}, Ljava/lang/Math;->min(JJ)J

    .line 9
    .line 10
    .line 11
    move-result-wide v0

    .line 12
    long-to-int v1, v0

    .line 13
    int-to-long v7, v1

    .line 14
    sget-object v9, Ljava/nio/channels/FileChannel$MapMode;->READ_ONLY:Ljava/nio/channels/FileChannel$MapMode;

    .line 15
    .line 16
    move-object v0, v6

    .line 17
    move-object v1, v9

    .line 18
    move-wide v2, p1

    .line 19
    move-wide v4, v7

    .line 20
    invoke-virtual/range {v0 .. v5}, Ljava/nio/channels/FileChannel;->map(Ljava/nio/channels/FileChannel$MapMode;JJ)Ljava/nio/MappedByteBuffer;

    .line 21
    .line 22
    .line 23
    move-result-object v10

    .line 24
    add-long/2addr p1, p3

    .line 25
    sub-long v2, p1, v7

    .line 26
    .line 27
    move-object v0, v6

    .line 28
    move-object v1, v9

    .line 29
    move-wide v4, v7

    .line 30
    invoke-virtual/range {v0 .. v5}, Ljava/nio/channels/FileChannel;->map(Ljava/nio/channels/FileChannel$MapMode;JJ)Ljava/nio/MappedByteBuffer;

    .line 31
    .line 32
    .line 33
    move-result-object p1

    .line 34
    invoke-static {p3, p4, v10, p1}, Lcom/mxtech/subtitle/service/b;->m(JLjava/nio/ByteBuffer;Ljava/nio/ByteBuffer;)Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 38
    :try_start_2
    invoke-virtual {v6}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 39
    .line 40
    .line 41
    invoke-virtual {p0}, Ljava/io/FileInputStream;->close()V

    .line 42
    .line 43
    .line 44
    return-object p1

    .line 45
    :catchall_0
    move-exception p1

    .line 46
    goto :goto_0

    .line 47
    :catchall_1
    move-exception p1

    .line 48
    :try_start_3
    invoke-virtual {v6}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->close()V

    .line 49
    .line 50
    .line 51
    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 52
    :goto_0
    invoke-virtual {p0}, Ljava/io/FileInputStream;->close()V

    .line 53
    .line 54
    .line 55
    throw p1
.end method

.method public static q([LYt0;)[Ljava/util/Locale;
    .locals 16
    .annotation build Landroid/annotation/TargetApi;
        value = 0x8
    .end annotation

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    const/4 v2, 0x0

    .line 4
    const-string v4, ""

    .line 5
    .line 6
    const-string v5, "MX.OpenSubtitles"

    .line 7
    .line 8
    const/16 v0, 0x1000

    .line 9
    .line 10
    new-array v6, v0, [B

    .line 11
    .line 12
    array-length v7, v1

    .line 13
    new-instance v8, Ljava/util/ArrayList;

    .line 14
    .line 15
    invoke-direct {v8, v7}, Ljava/util/ArrayList;-><init>(I)V

    .line 16
    .line 17
    .line 18
    new-array v9, v7, [Ljava/util/Locale;

    .line 19
    .line 20
    new-array v10, v7, [Ljava/lang/String;

    .line 21
    .line 22
    :try_start_0
    const-string v0, "MD5"

    .line 23
    .line 24
    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    .line 25
    .line 26
    .line 27
    move-result-object v11

    .line 28
    new-instance v12, Ljava/io/ByteArrayOutputStream;

    .line 29
    .line 30
    const v0, 0x2aaaa

    .line 31
    .line 32
    .line 33
    invoke-direct {v12, v0}, Ljava/io/ByteArrayOutputStream;-><init>(I)V
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0

    .line 34
    .line 35
    .line 36
    const/4 v13, 0x0

    .line 37
    :goto_0
    if-ge v13, v7, :cond_4

    .line 38
    .line 39
    :try_start_1
    invoke-virtual {v11}, Ljava/security/MessageDigest;->reset()V

    .line 40
    .line 41
    .line 42
    invoke-virtual {v12}, Ljava/io/ByteArrayOutputStream;->reset()V

    .line 43
    .line 44
    .line 45
    aget-object v0, v1, v13

    .line 46
    .line 47
    invoke-virtual {v0}, LYt0;->a()Ljava/io/InputStream;

    .line 48
    .line 49
    .line 50
    move-result-object v14

    .line 51
    new-instance v0, Landroid/util/Base64OutputStream;

    .line 52
    .line 53
    const/4 v15, 0x3

    .line 54
    invoke-direct {v0, v12, v15}, Landroid/util/Base64OutputStream;-><init>(Ljava/io/OutputStream;I)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_1 .. :try_end_1} :catch_0

    .line 55
    .line 56
    .line 57
    const/4 v15, 0x0

    .line 58
    :cond_0
    :try_start_2
    invoke-virtual {v14, v6}, Ljava/io/InputStream;->read([B)I

    .line 59
    .line 60
    .line 61
    move-result v3

    .line 62
    if-gez v3, :cond_1

    .line 63
    .line 64
    goto :goto_1

    .line 65
    :cond_1
    add-int/2addr v15, v3

    .line 66
    invoke-virtual {v11, v6, v2, v3}, Ljava/security/MessageDigest;->update([BII)V

    .line 67
    .line 68
    .line 69
    invoke-virtual {v0, v6, v2, v3}, Landroid/util/Base64OutputStream;->write([BII)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 70
    .line 71
    .line 72
    const/high16 v3, 0x40000

    .line 73
    .line 74
    if-lt v15, v3, :cond_0

    .line 75
    .line 76
    :goto_1
    if-nez v15, :cond_3

    .line 77
    .line 78
    :cond_2
    :goto_2
    :try_start_3
    invoke-virtual {v14}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_3 .. :try_end_3} :catch_0

    .line 79
    .line 80
    .line 81
    :goto_3
    const/4 v3, 0x1

    .line 82
    goto :goto_5

    .line 83
    :catch_0
    move-exception v0

    .line 84
    goto/16 :goto_7

    .line 85
    .line 86
    :catch_1
    move-exception v0

    .line 87
    goto :goto_4

    .line 88
    :cond_3
    :try_start_4
    invoke-virtual {v11}, Ljava/security/MessageDigest;->digest()[B

    .line 89
    .line 90
    .line 91
    move-result-object v3

    .line 92
    invoke-static {v3}, Lbh;->a([B)Ljava/lang/String;

    .line 93
    .line 94
    .line 95
    move-result-object v3

    .line 96
    sget-object v15, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 97
    .line 98
    invoke-virtual {v3, v15}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 99
    .line 100
    .line 101
    move-result-object v3

    .line 102
    aput-object v3, v10, v13

    .line 103
    .line 104
    invoke-virtual {v0}, Landroid/util/Base64OutputStream;->close()V

    .line 105
    .line 106
    .line 107
    const-string v0, "ASCII"

    .line 108
    .line 109
    invoke-virtual {v12, v0}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    .line 110
    .line 111
    .line 112
    move-result-object v0

    .line 113
    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 114
    .line 115
    .line 116
    sget-boolean v0, LV90;->W0:Z

    .line 117
    .line 118
    if-eqz v0, :cond_2

    .line 119
    .line 120
    new-instance v0, Ljava/lang/StringBuilder;

    .line 121
    .line 122
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 123
    .line 124
    .line 125
    aget-object v3, v1, v13

    .line 126
    .line 127
    iget-object v3, v3, LYt0;->a:Landroid/net/Uri;

    .line 128
    .line 129
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 130
    .line 131
    .line 132
    const-string v3, " ==MD5==> "

    .line 133
    .line 134
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 135
    .line 136
    .line 137
    aget-object v3, v10, v13

    .line 138
    .line 139
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 140
    .line 141
    .line 142
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 143
    .line 144
    .line 145
    move-result-object v0

    .line 146
    invoke-static {v5, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 147
    .line 148
    .line 149
    goto :goto_2

    .line 150
    :catchall_0
    move-exception v0

    .line 151
    :try_start_5
    invoke-virtual {v14}, Ljava/io/InputStream;->close()V

    .line 152
    .line 153
    .line 154
    throw v0
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_5 .. :try_end_5} :catch_0

    .line 155
    :goto_4
    :try_start_6
    invoke-static {v5, v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 156
    .line 157
    .line 158
    goto :goto_3

    .line 159
    :goto_5
    add-int/2addr v13, v3

    .line 160
    goto :goto_0

    .line 161
    :cond_4
    const/4 v3, 0x1

    .line 162
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    .line 163
    .line 164
    .line 165
    move-result v0

    .line 166
    if-lez v0, :cond_7

    .line 167
    .line 168
    const-string v0, "DetectLanguage"

    .line 169
    .line 170
    new-array v1, v3, [Ljava/lang/Object;

    .line 171
    .line 172
    aput-object v8, v1, v2

    .line 173
    .line 174
    invoke-static {v3, v0, v1}, Lcom/mxtech/subtitle/service/b;->r(ILjava/lang/String;[Ljava/lang/Object;)Ljava/util/Map;

    .line 175
    .line 176
    .line 177
    move-result-object v0

    .line 178
    const-string v1, "data"

    .line 179
    .line 180
    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 181
    .line 182
    .line 183
    move-result-object v0

    .line 184
    instance-of v1, v0, Ljava/util/Map;

    .line 185
    .line 186
    if-eqz v1, :cond_7

    .line 187
    .line 188
    check-cast v0, Ljava/util/Map;

    .line 189
    .line 190
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 191
    .line 192
    .line 193
    move-result-object v0

    .line 194
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 195
    .line 196
    .line 197
    move-result-object v0

    .line 198
    :cond_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 199
    .line 200
    .line 201
    move-result v1

    .line 202
    if-eqz v1, :cond_7

    .line 203
    .line 204
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 205
    .line 206
    .line 207
    move-result-object v1

    .line 208
    check-cast v1, Ljava/util/Map$Entry;

    .line 209
    .line 210
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 211
    .line 212
    .line 213
    move-result-object v3

    .line 214
    check-cast v3, Ljava/lang/String;

    .line 215
    .line 216
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 217
    .line 218
    .line 219
    move-result-object v1

    .line 220
    check-cast v1, Ljava/lang/String;

    .line 221
    .line 222
    const/4 v6, 0x0

    .line 223
    :goto_6
    if-ge v6, v7, :cond_5

    .line 224
    .line 225
    aget-object v8, v10, v6

    .line 226
    .line 227
    invoke-virtual {v8, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 228
    .line 229
    .line 230
    move-result v8

    .line 231
    if-eqz v8, :cond_6

    .line 232
    .line 233
    invoke-static {v1}, Lcom/mxtech/subtitle/service/b;->D(Ljava/lang/String;)Ljava/util/Locale;

    .line 234
    .line 235
    .line 236
    move-result-object v8

    .line 237
    aput-object v8, v9, v6
    :try_end_6
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_6 .. :try_end_6} :catch_0

    .line 238
    .line 239
    :cond_6
    const/4 v8, 0x1

    .line 240
    add-int/2addr v6, v8

    .line 241
    goto :goto_6

    .line 242
    :cond_7
    return-object v9

    .line 243
    :goto_7
    invoke-static {v5, v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 244
    .line 245
    .line 246
    new-instance v1, Lcom/mxtech/subtitle/service/SubtitleService$LocalException;

    .line 247
    .line 248
    invoke-direct {v1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    .line 249
    .line 250
    .line 251
    throw v1
.end method

.method public static varargs declared-synchronized r(ILjava/lang/String;[Ljava/lang/Object;)Ljava/util/Map;
    .locals 2

    .line 1
    const-class v0, Lcom/mxtech/subtitle/service/b;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    const/4 v1, 0x2

    .line 5
    :try_start_0
    invoke-static {v1, p0, p1, p2}, Lcom/mxtech/subtitle/service/b;->s(IILjava/lang/String;[Ljava/lang/Object;)Ljava/util/Map;

    .line 6
    .line 7
    .line 8
    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 9
    monitor-exit v0

    .line 10
    return-object p0

    .line 11
    :catchall_0
    move-exception p0

    .line 12
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 13
    throw p0
.end method

.method public static varargs s(IILjava/lang/String;[Ljava/lang/Object;)Ljava/util/Map;
    .locals 7

    .line 1
    and-int/lit8 v0, p1, 0x1

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    const/4 v2, 0x0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    const/4 v0, 0x1

    .line 8
    goto :goto_0

    .line 9
    :cond_0
    const/4 v0, 0x0

    .line 10
    :goto_0
    const/16 v3, 0x191

    .line 11
    .line 12
    const-string v4, ""

    .line 13
    .line 14
    if-eqz v0, :cond_1

    .line 15
    .line 16
    :try_start_0
    invoke-static {}, Lcom/mxtech/subtitle/service/b;->C()Z

    .line 17
    .line 18
    .line 19
    move-result v5

    .line 20
    if-eqz v5, :cond_5

    .line 21
    .line 22
    goto :goto_1

    .line 23
    :catch_0
    move-exception p0

    .line 24
    goto :goto_3

    .line 25
    :catch_1
    move-exception p0

    .line 26
    goto/16 :goto_4

    .line 27
    .line 28
    :cond_1
    :goto_1
    array-length v5, p3

    .line 29
    add-int/2addr v5, v1

    .line 30
    new-array v5, v5, [Ljava/lang/Object;

    .line 31
    .line 32
    if-eqz v0, :cond_2

    .line 33
    .line 34
    sget-object v6, Lcom/mxtech/subtitle/service/b;->g:Ljava/lang/String;

    .line 35
    .line 36
    goto :goto_2

    .line 37
    :cond_2
    move-object v6, v4

    .line 38
    :goto_2
    aput-object v6, v5, v2

    .line 39
    .line 40
    array-length v6, p3

    .line 41
    invoke-static {p3, v2, v5, v1, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 42
    .line 43
    .line 44
    const/4 v2, 0x2

    .line 45
    invoke-static {v2, p2, v5}, Lcom/mxtech/subtitle/service/b;->j(ILjava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 46
    .line 47
    .line 48
    move-result-object v2

    .line 49
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    .line 50
    .line 51
    .line 52
    move-result-wide v5

    .line 53
    sput-wide v5, Lcom/mxtech/subtitle/service/b;->i:J

    .line 54
    .line 55
    instance-of v5, v2, Ljava/util/Map;

    .line 56
    .line 57
    if-eqz v5, :cond_5

    .line 58
    .line 59
    check-cast v2, Ljava/util/Map;

    .line 60
    .line 61
    invoke-static {v2}, Lcom/mxtech/subtitle/service/b;->l(Ljava/util/Map;)Z

    .line 62
    .line 63
    .line 64
    move-result v5

    .line 65
    if-eqz v5, :cond_3

    .line 66
    .line 67
    return-object v2

    .line 68
    :cond_3
    if-eqz v0, :cond_5

    .line 69
    .line 70
    sget v0, Lcom/mxtech/subtitle/service/b;->j:I

    .line 71
    .line 72
    const/16 v2, 0x196

    .line 73
    .line 74
    if-eq v0, v2, :cond_4

    .line 75
    .line 76
    if-ne v0, v3, :cond_5

    .line 77
    .line 78
    :cond_4
    const/4 v0, 0x0

    .line 79
    sput-object v0, Lcom/mxtech/subtitle/service/b;->g:Ljava/lang/String;

    .line 80
    .line 81
    if-lez p0, :cond_5

    .line 82
    .line 83
    sub-int/2addr p0, v1

    .line 84
    invoke-static {p0, p1, p2, p3}, Lcom/mxtech/subtitle/service/b;->s(IILjava/lang/String;[Ljava/lang/Object;)Ljava/util/Map;

    .line 85
    .line 86
    .line 87
    move-result-object p0
    :try_end_0
    .catch Ljava/net/UnknownHostException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 88
    return-object p0

    .line 89
    :goto_3
    const-string p1, "MX.OpenSubtitles"

    .line 90
    .line 91
    invoke-static {p1, v4, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 92
    .line 93
    .line 94
    :cond_5
    sget p0, Lcom/mxtech/subtitle/service/b;->j:I

    .line 95
    .line 96
    if-lez p0, :cond_c

    .line 97
    .line 98
    const/16 p1, 0x12c

    .line 99
    .line 100
    if-lt p0, p1, :cond_b

    .line 101
    .line 102
    if-eq p0, v3, :cond_a

    .line 103
    .line 104
    const/16 p1, 0x192

    .line 105
    .line 106
    if-eq p0, p1, :cond_9

    .line 107
    .line 108
    const/16 p1, 0x197

    .line 109
    .line 110
    if-eq p0, p1, :cond_8

    .line 111
    .line 112
    const/16 p1, 0x1a1

    .line 113
    .line 114
    if-eq p0, p1, :cond_7

    .line 115
    .line 116
    const/16 p1, 0x1a2

    .line 117
    .line 118
    if-eq p0, p1, :cond_6

    .line 119
    .line 120
    new-instance p0, Lcom/mxtech/subtitle/service/SubtitleService$ServerException;

    .line 121
    .line 122
    invoke-direct {p0}, Lcom/mxtech/subtitle/service/SubtitleService$ServerException;-><init>()V

    .line 123
    .line 124
    .line 125
    throw p0

    .line 126
    :cond_6
    new-instance p0, Lcom/mxtech/subtitle/service/SubtitleService$EmailAlreadyUsedException;

    .line 127
    .line 128
    invoke-direct {p0}, Lcom/mxtech/subtitle/service/SubtitleService$EmailAlreadyUsedException;-><init>()V

    .line 129
    .line 130
    .line 131
    throw p0

    .line 132
    :cond_7
    new-instance p0, Lcom/mxtech/subtitle/service/SubtitleService$UsernameExistException;

    .line 133
    .line 134
    invoke-direct {p0}, Lcom/mxtech/subtitle/service/SubtitleService$UsernameExistException;-><init>()V

    .line 135
    .line 136
    .line 137
    throw p0

    .line 138
    :cond_8
    new-instance p0, Lcom/mxtech/subtitle/service/SubtitleService$DownloadLimitReachedException;

    .line 139
    .line 140
    invoke-direct {p0}, Lcom/mxtech/subtitle/service/SubtitleService$DownloadLimitReachedException;-><init>()V

    .line 141
    .line 142
    .line 143
    throw p0

    .line 144
    :cond_9
    new-instance p0, Lcom/mxtech/subtitle/service/SubtitleService$SubtitleFormatUnrecognized;

    .line 145
    .line 146
    invoke-direct {p0}, Lcom/mxtech/subtitle/service/SubtitleService$SubtitleFormatUnrecognized;-><init>()V

    .line 147
    .line 148
    .line 149
    throw p0

    .line 150
    :cond_a
    new-instance p0, Lcom/mxtech/subtitle/service/SubtitleService$UnauthorizedException;

    .line 151
    .line 152
    invoke-direct {p0}, Lcom/mxtech/subtitle/service/SubtitleService$UnauthorizedException;-><init>()V

    .line 153
    .line 154
    .line 155
    throw p0

    .line 156
    :cond_b
    new-instance p0, Lcom/mxtech/subtitle/service/SubtitleService$SubtitleServiceException;

    .line 157
    .line 158
    invoke-direct {p0}, Lcom/mxtech/subtitle/service/SubtitleService$SubtitleServiceException;-><init>()V

    .line 159
    .line 160
    .line 161
    throw p0

    .line 162
    :cond_c
    sget p0, Lcom/mxtech/subtitle/service/b;->k:I

    .line 163
    .line 164
    if-lez p0, :cond_d

    .line 165
    .line 166
    new-instance p0, Lcom/mxtech/subtitle/service/SubtitleService$ServerException;

    .line 167
    .line 168
    invoke-direct {p0}, Lcom/mxtech/subtitle/service/SubtitleService$ServerException;-><init>()V

    .line 169
    .line 170
    .line 171
    throw p0

    .line 172
    :cond_d
    new-instance p0, Lcom/mxtech/subtitle/service/SubtitleService$NetworkException;

    .line 173
    .line 174
    invoke-direct {p0}, Lcom/mxtech/subtitle/service/SubtitleService$NetworkException;-><init>()V

    .line 175
    .line 176
    .line 177
    throw p0

    .line 178
    :goto_4
    new-instance p1, Lcom/mxtech/subtitle/service/SubtitleService$NoNetworkException;

    .line 179
    .line 180
    invoke-direct {p1, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    .line 181
    .line 182
    .line 183
    throw p1
.end method

.method public static t(Ljava/io/File;Ljava/lang/String;)V
    .locals 9

    .line 1
    const-string v0, ""

    .line 2
    .line 3
    const-string v1, "MX.OpenSubtitles"

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    :try_start_0
    invoke-static {}, LwJ;->d()LwJ;

    .line 7
    .line 8
    .line 9
    move-result-object v3

    .line 10
    invoke-static {}, Lcom/mxtech/subtitle/service/b;->i()Ljava/util/HashMap;

    .line 11
    .line 12
    .line 13
    move-result-object v5

    .line 14
    const/4 v6, 0x0

    .line 15
    const/4 v7, 0x0

    .line 16
    const/4 v8, 0x0

    .line 17
    move-object v4, p1

    .line 18
    invoke-virtual/range {v3 .. v8}, LwJ;->a(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;II)Ljava/net/HttpURLConnection;

    .line 19
    .line 20
    .line 21
    move-result-object p1
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_d
    .catch Lcom/mxtech/net/HttpServerException; {:try_start_0 .. :try_end_0} :catch_c
    .catch Ljava/net/UnknownHostException; {:try_start_0 .. :try_end_0} :catch_b
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_a
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 22
    :try_start_1
    invoke-virtual {p1}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    .line 23
    .line 24
    .line 25
    move-result-object v2
    :try_end_1
    .catch Ljava/net/MalformedURLException; {:try_start_1 .. :try_end_1} :catch_9
    .catch Lcom/mxtech/net/HttpServerException; {:try_start_1 .. :try_end_1} :catch_8
    .catch Ljava/net/UnknownHostException; {:try_start_1 .. :try_end_1} :catch_7
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_6
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 26
    :try_start_2
    new-instance v3, Ljava/util/zip/GZIPInputStream;

    .line 27
    .line 28
    invoke-direct {v3, v2}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_2
    .catch Ljava/util/zip/ZipException; {:try_start_2 .. :try_end_2} :catch_5
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_4
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 29
    .line 30
    .line 31
    :try_start_3
    invoke-static {p0}, Lcom/mxtech/io/Files;->E(Ljava/io/File;)Ljava/io/OutputStream;

    .line 32
    .line 33
    .line 34
    move-result-object p0
    :try_end_3
    .catch Ljava/util/zip/ZipException; {:try_start_3 .. :try_end_3} :catch_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 35
    const/16 v2, 0x2000

    .line 36
    .line 37
    :try_start_4
    new-array v2, v2, [B

    .line 38
    .line 39
    invoke-static {v3, p0, v2}, LfN0;->m(Ljava/io/InputStream;Ljava/io/OutputStream;[B)V

    .line 40
    .line 41
    .line 42
    invoke-virtual {p0}, Ljava/io/OutputStream;->flush()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 43
    .line 44
    .line 45
    :try_start_5
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V
    :try_end_5
    .catch Ljava/util/zip/ZipException; {:try_start_5 .. :try_end_5} :catch_3
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_2
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 46
    .line 47
    .line 48
    :try_start_6
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_0

    .line 49
    .line 50
    .line 51
    :try_start_7
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_1

    .line 52
    .line 53
    .line 54
    goto :goto_0

    .line 55
    :catch_0
    move-exception p0

    .line 56
    invoke-static {v1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 57
    .line 58
    .line 59
    :catch_1
    :goto_0
    return-void

    .line 60
    :catchall_0
    move-exception p0

    .line 61
    move-object v2, v3

    .line 62
    goto/16 :goto_c

    .line 63
    .line 64
    :catch_2
    move-exception p0

    .line 65
    move-object v2, v3

    .line 66
    goto :goto_1

    .line 67
    :catch_3
    move-exception p0

    .line 68
    move-object v2, v3

    .line 69
    goto :goto_2

    .line 70
    :catchall_1
    move-exception v2

    .line 71
    :try_start_8
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V

    .line 72
    .line 73
    .line 74
    throw v2
    :try_end_8
    .catch Ljava/util/zip/ZipException; {:try_start_8 .. :try_end_8} :catch_3
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_2
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 75
    :catchall_2
    move-exception p0

    .line 76
    goto/16 :goto_c

    .line 77
    .line 78
    :catch_4
    move-exception p0

    .line 79
    goto :goto_1

    .line 80
    :catch_5
    move-exception p0

    .line 81
    goto :goto_2

    .line 82
    :goto_1
    :try_start_9
    invoke-static {v1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 83
    .line 84
    .line 85
    new-instance v3, Lcom/mxtech/subtitle/service/SubtitleService$SubtitleFileWriteException;

    .line 86
    .line 87
    invoke-direct {v3, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    .line 88
    .line 89
    .line 90
    throw v3

    .line 91
    :goto_2
    invoke-static {v1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 92
    .line 93
    .line 94
    new-instance v3, Lcom/mxtech/subtitle/service/SubtitleService$ServerDataFormatException;

    .line 95
    .line 96
    invoke-direct {v3, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    .line 97
    .line 98
    .line 99
    throw v3

    .line 100
    :catch_6
    move-exception p0

    .line 101
    goto :goto_8

    .line 102
    :catch_7
    move-exception p0

    .line 103
    goto :goto_9

    .line 104
    :catch_8
    move-exception p0

    .line 105
    goto :goto_a

    .line 106
    :catch_9
    move-exception p0

    .line 107
    goto :goto_b

    .line 108
    :goto_3
    move-object p1, v2

    .line 109
    goto :goto_c

    .line 110
    :goto_4
    move-object p1, v2

    .line 111
    goto :goto_8

    .line 112
    :goto_5
    move-object p1, v2

    .line 113
    goto :goto_9

    .line 114
    :goto_6
    move-object p1, v2

    .line 115
    goto :goto_a

    .line 116
    :goto_7
    move-object p1, v2

    .line 117
    goto :goto_b

    .line 118
    :catchall_3
    move-exception p0

    .line 119
    goto :goto_3

    .line 120
    :catch_a
    move-exception p0

    .line 121
    goto :goto_4

    .line 122
    :catch_b
    move-exception p0

    .line 123
    goto :goto_5

    .line 124
    :catch_c
    move-exception p0

    .line 125
    goto :goto_6

    .line 126
    :catch_d
    move-exception p0

    .line 127
    goto :goto_7

    .line 128
    :goto_8
    invoke-static {v1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 129
    .line 130
    .line 131
    new-instance v3, Lcom/mxtech/subtitle/service/SubtitleService$NetworkException;

    .line 132
    .line 133
    invoke-direct {v3, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    .line 134
    .line 135
    .line 136
    throw v3

    .line 137
    :goto_9
    invoke-static {v1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 138
    .line 139
    .line 140
    new-instance v3, Lcom/mxtech/subtitle/service/SubtitleService$NoNetworkException;

    .line 141
    .line 142
    invoke-direct {v3, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    .line 143
    .line 144
    .line 145
    throw v3

    .line 146
    :goto_a
    invoke-static {v1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 147
    .line 148
    .line 149
    new-instance v3, Lcom/mxtech/subtitle/service/SubtitleService$ServerException;

    .line 150
    .line 151
    invoke-direct {v3, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    .line 152
    .line 153
    .line 154
    throw v3

    .line 155
    :goto_b
    invoke-static {v1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 156
    .line 157
    .line 158
    new-instance v3, Lcom/mxtech/subtitle/service/SubtitleService$ServerDataFormatException;

    .line 159
    .line 160
    invoke-direct {v3, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    .line 161
    .line 162
    .line 163
    throw v3
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    .line 164
    :goto_c
    if-eqz v2, :cond_0

    .line 165
    .line 166
    :try_start_a
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_e

    .line 167
    .line 168
    .line 169
    goto :goto_d

    .line 170
    :catch_e
    move-exception p1

    .line 171
    invoke-static {v1, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 172
    .line 173
    .line 174
    goto :goto_e

    .line 175
    :cond_0
    :goto_d
    if-eqz p1, :cond_1

    .line 176
    .line 177
    :try_start_b
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_f

    .line 178
    .line 179
    .line 180
    :catch_f
    :cond_1
    :goto_e
    throw p0
.end method

.method public static u(Ljava/io/File;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lcom/mxtech/subtitle/service/b;->t(Ljava/io/File;Ljava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static v(Ljava/lang/Object;)D
    .locals 2

    .line 1
    if-eqz p0, :cond_5

    .line 2
    .line 3
    instance-of v0, p0, Ljava/lang/Float;

    .line 4
    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    check-cast p0, Ljava/lang/Float;

    .line 8
    .line 9
    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    float-to-double v0, p0

    .line 14
    return-wide v0

    .line 15
    :cond_0
    instance-of v0, p0, Ljava/lang/Double;

    .line 16
    .line 17
    if-eqz v0, :cond_1

    .line 18
    .line 19
    check-cast p0, Ljava/lang/Double;

    .line 20
    .line 21
    invoke-virtual {p0}, Ljava/lang/Double;->doubleValue()D

    .line 22
    .line 23
    .line 24
    move-result-wide v0

    .line 25
    return-wide v0

    .line 26
    :cond_1
    instance-of v0, p0, Ljava/lang/String;

    .line 27
    .line 28
    if-eqz v0, :cond_2

    .line 29
    .line 30
    move-object v0, p0

    .line 31
    check-cast v0, Ljava/lang/String;

    .line 32
    .line 33
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 34
    .line 35
    .line 36
    move-result v0

    .line 37
    if-lez v0, :cond_5

    .line 38
    .line 39
    :try_start_0
    check-cast p0, Ljava/lang/String;

    .line 40
    .line 41
    invoke-static {p0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    .line 42
    .line 43
    .line 44
    move-result-wide v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 45
    return-wide v0

    .line 46
    :catch_0
    move-exception p0

    .line 47
    sget-boolean v0, LV90;->W0:Z

    .line 48
    .line 49
    if-eqz v0, :cond_5

    .line 50
    .line 51
    const-string v0, "MX.OpenSubtitles"

    .line 52
    .line 53
    const-string v1, ""

    .line 54
    .line 55
    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 56
    .line 57
    .line 58
    goto :goto_0

    .line 59
    :cond_2
    instance-of v0, p0, Ljava/lang/Long;

    .line 60
    .line 61
    if-eqz v0, :cond_3

    .line 62
    .line 63
    check-cast p0, Ljava/lang/Long;

    .line 64
    .line 65
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    .line 66
    .line 67
    .line 68
    move-result-wide v0

    .line 69
    long-to-double v0, v0

    .line 70
    return-wide v0

    .line 71
    :cond_3
    instance-of v0, p0, Ljava/lang/Integer;

    .line 72
    .line 73
    if-eqz v0, :cond_4

    .line 74
    .line 75
    check-cast p0, Ljava/lang/Integer;

    .line 76
    .line 77
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    .line 78
    .line 79
    .line 80
    move-result p0

    .line 81
    int-to-double v0, p0

    .line 82
    return-wide v0

    .line 83
    :cond_4
    instance-of v0, p0, Ljava/lang/Short;

    .line 84
    .line 85
    if-eqz v0, :cond_5

    .line 86
    .line 87
    check-cast p0, Ljava/lang/Short;

    .line 88
    .line 89
    invoke-virtual {p0}, Ljava/lang/Short;->shortValue()S

    .line 90
    .line 91
    .line 92
    move-result p0

    .line 93
    int-to-double v0, p0

    .line 94
    return-wide v0

    .line 95
    :cond_5
    :goto_0
    const-wide/16 v0, 0x0

    .line 96
    .line 97
    return-wide v0
.end method

.method public static w(JLjava/lang/Object;)J
    .locals 2

    .line 1
    if-eqz p2, :cond_3

    .line 2
    .line 3
    instance-of v0, p2, Ljava/lang/Long;

    .line 4
    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    check-cast p2, Ljava/lang/Long;

    .line 8
    .line 9
    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    .line 10
    .line 11
    .line 12
    move-result-wide p0

    .line 13
    return-wide p0

    .line 14
    :cond_0
    instance-of v0, p2, Ljava/lang/Integer;

    .line 15
    .line 16
    if-eqz v0, :cond_1

    .line 17
    .line 18
    check-cast p2, Ljava/lang/Integer;

    .line 19
    .line 20
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    .line 21
    .line 22
    .line 23
    move-result p0

    .line 24
    int-to-long p0, p0

    .line 25
    return-wide p0

    .line 26
    :cond_1
    instance-of v0, p2, Ljava/lang/Short;

    .line 27
    .line 28
    if-eqz v0, :cond_2

    .line 29
    .line 30
    check-cast p2, Ljava/lang/Short;

    .line 31
    .line 32
    invoke-virtual {p2}, Ljava/lang/Short;->shortValue()S

    .line 33
    .line 34
    .line 35
    move-result p0

    .line 36
    int-to-long p0, p0

    .line 37
    return-wide p0

    .line 38
    :cond_2
    instance-of v0, p2, Ljava/lang/String;

    .line 39
    .line 40
    if-eqz v0, :cond_3

    .line 41
    .line 42
    move-object v0, p2

    .line 43
    check-cast v0, Ljava/lang/String;

    .line 44
    .line 45
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 46
    .line 47
    .line 48
    move-result v0

    .line 49
    if-lez v0, :cond_3

    .line 50
    .line 51
    :try_start_0
    check-cast p2, Ljava/lang/String;

    .line 52
    .line 53
    invoke-static {p2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    .line 54
    .line 55
    .line 56
    move-result-wide p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 57
    return-wide p0

    .line 58
    :catch_0
    move-exception p2

    .line 59
    sget-boolean v0, LV90;->W0:Z

    .line 60
    .line 61
    if-eqz v0, :cond_3

    .line 62
    .line 63
    const-string v0, "MX.OpenSubtitles"

    .line 64
    .line 65
    const-string v1, ""

    .line 66
    .line 67
    invoke-static {v0, v1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 68
    .line 69
    .line 70
    :cond_3
    return-wide p0
.end method

.method public static x(JLjava/util/Map;Ljava/lang/String;)J
    .locals 0

    .line 1
    invoke-interface {p2, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object p2

    .line 5
    invoke-static {p0, p1, p2}, Lcom/mxtech/subtitle/service/b;->w(JLjava/lang/Object;)J

    .line 6
    .line 7
    .line 8
    move-result-wide p0

    .line 9
    return-wide p0
.end method

.method public static y(Ljava/lang/Object;)J
    .locals 3

    .line 1
    if-eqz p0, :cond_3

    .line 2
    .line 3
    instance-of v0, p0, Ljava/lang/Long;

    .line 4
    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    check-cast p0, Ljava/lang/Long;

    .line 8
    .line 9
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    .line 10
    .line 11
    .line 12
    move-result-wide v0

    .line 13
    return-wide v0

    .line 14
    :cond_0
    instance-of v0, p0, Ljava/lang/Integer;

    .line 15
    .line 16
    if-eqz v0, :cond_1

    .line 17
    .line 18
    check-cast p0, Ljava/lang/Integer;

    .line 19
    .line 20
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    .line 21
    .line 22
    .line 23
    move-result p0

    .line 24
    int-to-long v0, p0

    .line 25
    return-wide v0

    .line 26
    :cond_1
    instance-of v0, p0, Ljava/lang/Short;

    .line 27
    .line 28
    if-eqz v0, :cond_2

    .line 29
    .line 30
    check-cast p0, Ljava/lang/Short;

    .line 31
    .line 32
    invoke-virtual {p0}, Ljava/lang/Short;->shortValue()S

    .line 33
    .line 34
    .line 35
    move-result p0

    .line 36
    int-to-long v0, p0

    .line 37
    return-wide v0

    .line 38
    :cond_2
    instance-of v0, p0, Ljava/lang/String;

    .line 39
    .line 40
    if-eqz v0, :cond_3

    .line 41
    .line 42
    move-object v0, p0

    .line 43
    check-cast v0, Ljava/lang/String;

    .line 44
    .line 45
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 46
    .line 47
    .line 48
    move-result v0

    .line 49
    if-lez v0, :cond_3

    .line 50
    .line 51
    :try_start_0
    move-object v0, p0

    .line 52
    check-cast v0, Ljava/lang/String;

    .line 53
    .line 54
    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    .line 55
    .line 56
    .line 57
    move-result-wide v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 58
    return-wide v0

    .line 59
    :catch_0
    move-exception v0

    .line 60
    sget-boolean v1, LV90;->W0:Z

    .line 61
    .line 62
    if-eqz v1, :cond_3

    .line 63
    .line 64
    const-string v1, "MX.OpenSubtitles"

    .line 65
    .line 66
    const-string v2, ""

    .line 67
    .line 68
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 69
    .line 70
    .line 71
    :cond_3
    new-instance v0, Lcom/mxtech/subtitle/service/SubtitleService$ServerDataFormatException;

    .line 72
    .line 73
    new-instance v1, Ljava/lang/StringBuilder;

    .line 74
    .line 75
    const-string v2, "Invalid number: "

    .line 76
    .line 77
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 78
    .line 79
    .line 80
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 81
    .line 82
    .line 83
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 84
    .line 85
    .line 86
    move-result-object p0

    .line 87
    invoke-direct {v0, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 88
    .line 89
    .line 90
    throw v0
.end method

.method public static z(Ljava/util/Locale;)Ljava/lang/String;
    .locals 5

    .line 1
    const/4 v0, 0x2

    .line 2
    if-nez p0, :cond_0

    .line 3
    .line 4
    const-string p0, ""

    .line 5
    .line 6
    return-object p0

    .line 7
    :cond_0
    invoke-virtual {p0}, Ljava/util/Locale;->toString()Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 12
    .line 13
    .line 14
    const-string v2, "zht"

    .line 15
    .line 16
    const/4 v3, -0x1

    .line 17
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    .line 18
    .line 19
    .line 20
    move-result v4

    .line 21
    sparse-switch v4, :sswitch_data_0

    .line 22
    .line 23
    .line 24
    goto :goto_0

    .line 25
    :sswitch_0
    const-string v4, "zh_TW"

    .line 26
    .line 27
    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 28
    .line 29
    .line 30
    move-result v1

    .line 31
    if-nez v1, :cond_1

    .line 32
    .line 33
    goto :goto_0

    .line 34
    :cond_1
    const/4 v3, 0x2

    .line 35
    goto :goto_0

    .line 36
    :sswitch_1
    const-string v4, "zh_CN"

    .line 37
    .line 38
    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 39
    .line 40
    .line 41
    move-result v1

    .line 42
    if-nez v1, :cond_2

    .line 43
    .line 44
    goto :goto_0

    .line 45
    :cond_2
    const/4 v3, 0x1

    .line 46
    goto :goto_0

    .line 47
    :sswitch_2
    const-string v4, "pt_BR"

    .line 48
    .line 49
    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 50
    .line 51
    .line 52
    move-result v1

    .line 53
    if-nez v1, :cond_3

    .line 54
    .line 55
    goto :goto_0

    .line 56
    :cond_3
    const/4 v3, 0x0

    .line 57
    :goto_0
    packed-switch v3, :pswitch_data_0

    .line 58
    .line 59
    .line 60
    invoke-virtual {p0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    .line 61
    .line 62
    .line 63
    move-result-object p0

    .line 64
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 65
    .line 66
    .line 67
    move-result v1

    .line 68
    if-eq v1, v0, :cond_4

    .line 69
    .line 70
    const/4 p0, 0x0

    .line 71
    return-object p0

    .line 72
    :cond_4
    const-string v0, "zh"

    .line 73
    .line 74
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 75
    .line 76
    .line 77
    move-result v0

    .line 78
    if-eqz v0, :cond_5

    .line 79
    .line 80
    return-object v2

    .line 81
    :cond_5
    sget-object v0, LFT;->c:LFT$a;

    .line 82
    .line 83
    invoke-virtual {v0, p0}, LFT$a;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 84
    .line 85
    .line 86
    move-result-object p0

    .line 87
    return-object p0

    .line 88
    :pswitch_0
    return-object v2

    .line 89
    :pswitch_1
    const-string p0, "chi"

    .line 90
    .line 91
    return-object p0

    .line 92
    :pswitch_2
    const-string p0, "pob"

    .line 93
    .line 94
    return-object p0

    .line 95
    :sswitch_data_0
    .sparse-switch
        0x660706b -> :sswitch_2
        0x6e7e71c -> :sswitch_1
        0x6e7e934 -> :sswitch_0
    .end sparse-switch

    .line 96
    .line 97
    .line 98
    .line 99
    .line 100
    .line 101
    .line 102
    .line 103
    .line 104
    .line 105
    .line 106
    .line 107
    .line 108
    .line 109
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public final A(LPW;)Lcom/mxtech/subtitle/service/b$d;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/mxtech/subtitle/service/b;->a:Lcom/mxtech/subtitle/service/b$d;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    iget-object v0, v0, Lcom/mxtech/subtitle/service/b$d;->b:LPW;

    .line 6
    .line 7
    invoke-virtual {p1, v0}, LPW;->equals(Ljava/lang/Object;)Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    iget-object p1, p0, Lcom/mxtech/subtitle/service/b;->a:Lcom/mxtech/subtitle/service/b$d;

    .line 14
    .line 15
    return-object p1

    .line 16
    :cond_0
    new-instance v0, Lcom/mxtech/subtitle/service/b$d;

    .line 17
    .line 18
    invoke-direct {v0, p0, p1}, Lcom/mxtech/subtitle/service/b$d;-><init>(Lcom/mxtech/subtitle/service/b;LPW;)V

    .line 19
    .line 20
    .line 21
    iput-object v0, p0, Lcom/mxtech/subtitle/service/b;->a:Lcom/mxtech/subtitle/service/b$d;

    .line 22
    .line 23
    return-object v0
.end method

.method public final B(LYt0;)Lcom/mxtech/subtitle/service/b$f;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/mxtech/subtitle/service/b;->b:Lcom/mxtech/subtitle/service/b$f;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    iget-object v0, v0, Lcom/mxtech/subtitle/service/b$f;->c:LYt0;

    .line 6
    .line 7
    invoke-virtual {p1, v0}, LYt0;->equals(Ljava/lang/Object;)Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    iget-object p1, p0, Lcom/mxtech/subtitle/service/b;->b:Lcom/mxtech/subtitle/service/b$f;

    .line 14
    .line 15
    return-object p1

    .line 16
    :cond_0
    new-instance v0, Lcom/mxtech/subtitle/service/b$f;

    .line 17
    .line 18
    invoke-direct {v0, p1}, Lcom/mxtech/subtitle/service/b$f;-><init>(LYt0;)V

    .line 19
    .line 20
    .line 21
    iput-object v0, p0, Lcom/mxtech/subtitle/service/b;->b:Lcom/mxtech/subtitle/service/b$f;

    .line 22
    .line 23
    return-object v0
.end method

.method public E([LPW;[Ljava/util/Locale;Ljava/lang/String;)[Lbu0;
    .locals 19

    .line 1
    move-object/from16 v0, p1

    .line 2
    .line 3
    move-object/from16 v1, p2

    .line 4
    .line 5
    move-object/from16 v2, p3

    .line 6
    .line 7
    const-string v4, "tag"

    .line 8
    .line 9
    const-string v5, "moviehash"

    .line 10
    .line 11
    const/4 v7, 0x1

    .line 12
    new-instance v8, Ljava/util/LinkedHashSet;

    .line 13
    .line 14
    array-length v9, v1

    .line 15
    invoke-direct {v8, v9}, Ljava/util/LinkedHashSet;-><init>(I)V

    .line 16
    .line 17
    .line 18
    array-length v9, v1

    .line 19
    const/4 v10, 0x0

    .line 20
    :goto_0
    if-ge v10, v9, :cond_1

    .line 21
    .line 22
    aget-object v11, v1, v10

    .line 23
    .line 24
    invoke-static {v11}, Lcom/mxtech/subtitle/service/b;->z(Ljava/util/Locale;)Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object v11

    .line 28
    if-eqz v11, :cond_0

    .line 29
    .line 30
    invoke-virtual {v8, v11}, Ljava/util/AbstractCollection;->add(Ljava/lang/Object;)Z

    .line 31
    .line 32
    .line 33
    :cond_0
    add-int/2addr v10, v7

    .line 34
    goto :goto_0

    .line 35
    :cond_1
    const-string v1, ","

    .line 36
    .line 37
    invoke-static {v1, v8}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object v1

    .line 41
    new-instance v8, Ljava/util/ArrayList;

    .line 42
    .line 43
    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 44
    .line 45
    .line 46
    new-instance v9, Ljava/util/ArrayList;

    .line 47
    .line 48
    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 49
    .line 50
    .line 51
    array-length v10, v0

    .line 52
    const/4 v11, 0x0

    .line 53
    :goto_1
    const-string v12, "Query #"

    .line 54
    .line 55
    const-string v13, "sublanguageid"

    .line 56
    .line 57
    const-string v14, "MX.OpenSubtitles"

    .line 58
    .line 59
    if-ge v11, v10, :cond_5

    .line 60
    .line 61
    aget-object v15, v0, v11

    .line 62
    .line 63
    invoke-virtual {v15}, LPW;->f()Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object v6

    .line 67
    const-string v3, ": "

    .line 68
    .line 69
    iget-object v7, v15, LPW;->d:Landroid/net/Uri;

    .line 70
    .line 71
    if-eqz v6, :cond_3

    .line 72
    .line 73
    new-instance v0, Ljava/util/HashMap;

    .line 74
    .line 75
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 76
    .line 77
    .line 78
    invoke-virtual {v0, v13, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 79
    .line 80
    .line 81
    invoke-virtual {v15}, LPW;->g()J

    .line 82
    .line 83
    .line 84
    move-result-wide v17

    .line 85
    move/from16 p2, v10

    .line 86
    .line 87
    invoke-static/range {v17 .. v18}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    .line 88
    .line 89
    .line 90
    move-result-object v10

    .line 91
    const-string v2, "moviebytesize"

    .line 92
    .line 93
    invoke-virtual {v0, v2, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 94
    .line 95
    .line 96
    invoke-virtual {v0, v5, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 97
    .line 98
    .line 99
    sget-boolean v2, LV90;->W0:Z

    .line 100
    .line 101
    if-eqz v2, :cond_2

    .line 102
    .line 103
    new-instance v2, Ljava/lang/StringBuilder;

    .line 104
    .line 105
    invoke-direct {v2, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 106
    .line 107
    .line 108
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    .line 109
    .line 110
    .line 111
    move-result v10

    .line 112
    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 113
    .line 114
    .line 115
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 116
    .line 117
    .line 118
    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 119
    .line 120
    .line 121
    const-string v10, " (by file) --> "

    .line 122
    .line 123
    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 124
    .line 125
    .line 126
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 127
    .line 128
    .line 129
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 130
    .line 131
    .line 132
    move-result-object v2

    .line 133
    invoke-static {v14, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 134
    .line 135
    .line 136
    :cond_2
    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 137
    .line 138
    .line 139
    new-instance v0, Lcom/mxtech/subtitle/service/b$e;

    .line 140
    .line 141
    invoke-direct {v0, v15, v6}, Lcom/mxtech/subtitle/service/b$e;-><init>(LPW;Ljava/lang/String;)V

    .line 142
    .line 143
    .line 144
    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 145
    .line 146
    .line 147
    goto :goto_2

    .line 148
    :cond_3
    move/from16 p2, v10

    .line 149
    .line 150
    :goto_2
    new-instance v0, Ljava/util/HashMap;

    .line 151
    .line 152
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 153
    .line 154
    .line 155
    iget-object v2, v15, LPW;->e:Ljava/lang/String;

    .line 156
    .line 157
    invoke-virtual {v0, v4, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 158
    .line 159
    .line 160
    invoke-virtual {v0, v13, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 161
    .line 162
    .line 163
    sget-boolean v2, LV90;->W0:Z

    .line 164
    .line 165
    if-eqz v2, :cond_4

    .line 166
    .line 167
    new-instance v2, Ljava/lang/StringBuilder;

    .line 168
    .line 169
    invoke-direct {v2, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 170
    .line 171
    .line 172
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    .line 173
    .line 174
    .line 175
    move-result v6

    .line 176
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 177
    .line 178
    .line 179
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 180
    .line 181
    .line 182
    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 183
    .line 184
    .line 185
    const-string v3, " (by tag) --> "

    .line 186
    .line 187
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 188
    .line 189
    .line 190
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 191
    .line 192
    .line 193
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 194
    .line 195
    .line 196
    move-result-object v2

    .line 197
    invoke-static {v14, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 198
    .line 199
    .line 200
    :cond_4
    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 201
    .line 202
    .line 203
    new-instance v0, Lcom/mxtech/subtitle/service/b$e;

    .line 204
    .line 205
    const/4 v2, 0x0

    .line 206
    invoke-direct {v0, v15, v2}, Lcom/mxtech/subtitle/service/b$e;-><init>(LPW;Ljava/lang/String;)V

    .line 207
    .line 208
    .line 209
    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 210
    .line 211
    .line 212
    const/4 v0, 0x1

    .line 213
    add-int/2addr v11, v0

    .line 214
    move-object/from16 v0, p1

    .line 215
    .line 216
    move/from16 v10, p2

    .line 217
    .line 218
    move-object/from16 v2, p3

    .line 219
    .line 220
    const/4 v7, 0x1

    .line 221
    goto/16 :goto_1

    .line 222
    .line 223
    :cond_5
    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->length()I

    .line 224
    .line 225
    .line 226
    move-result v0

    .line 227
    if-lez v0, :cond_7

    .line 228
    .line 229
    new-instance v0, Ljava/util/HashMap;

    .line 230
    .line 231
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 232
    .line 233
    .line 234
    invoke-virtual {v0, v13, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 235
    .line 236
    .line 237
    const-string v1, "query"

    .line 238
    .line 239
    move-object/from16 v2, p3

    .line 240
    .line 241
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 242
    .line 243
    .line 244
    sget-boolean v1, LV90;->W0:Z

    .line 245
    .line 246
    if-eqz v1, :cond_6

    .line 247
    .line 248
    new-instance v1, Ljava/lang/StringBuilder;

    .line 249
    .line 250
    invoke-direct {v1, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 251
    .line 252
    .line 253
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    .line 254
    .line 255
    .line 256
    move-result v3

    .line 257
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 258
    .line 259
    .line 260
    const-string v3, ":  ? (by query) --> "

    .line 261
    .line 262
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 263
    .line 264
    .line 265
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 266
    .line 267
    .line 268
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 269
    .line 270
    .line 271
    move-result-object v1

    .line 272
    invoke-static {v14, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 273
    .line 274
    .line 275
    :cond_6
    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 276
    .line 277
    .line 278
    goto :goto_3

    .line 279
    :cond_7
    move-object/from16 v2, p3

    .line 280
    .line 281
    :goto_3
    new-instance v0, Ljava/util/HashMap;

    .line 282
    .line 283
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 284
    .line 285
    .line 286
    const/16 v1, 0x64

    .line 287
    .line 288
    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    .line 289
    .line 290
    .line 291
    move-result-object v1

    .line 292
    const-string v3, "limit"

    .line 293
    .line 294
    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 295
    .line 296
    .line 297
    const-string v1, "SearchSubtitles"

    .line 298
    .line 299
    const/4 v3, 0x2

    .line 300
    new-array v6, v3, [Ljava/lang/Object;

    .line 301
    .line 302
    const/4 v7, 0x0

    .line 303
    aput-object v9, v6, v7

    .line 304
    .line 305
    const/4 v7, 0x1

    .line 306
    aput-object v0, v6, v7

    .line 307
    .line 308
    invoke-static {v7, v1, v6}, Lcom/mxtech/subtitle/service/b;->r(ILjava/lang/String;[Ljava/lang/Object;)Ljava/util/Map;

    .line 309
    .line 310
    .line 311
    move-result-object v0

    .line 312
    const-string v1, "data"

    .line 313
    .line 314
    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 315
    .line 316
    .line 317
    move-result-object v0

    .line 318
    instance-of v1, v0, [Ljava/lang/Object;

    .line 319
    .line 320
    if-eqz v1, :cond_19

    .line 321
    .line 322
    check-cast v0, [Ljava/lang/Object;

    .line 323
    .line 324
    new-instance v1, Ljava/util/ArrayList;

    .line 325
    .line 326
    array-length v6, v0

    .line 327
    invoke-direct {v1, v6}, Ljava/util/ArrayList;-><init>(I)V

    .line 328
    .line 329
    .line 330
    array-length v6, v0

    .line 331
    const/4 v7, 0x0

    .line 332
    const/4 v9, 0x0

    .line 333
    :goto_4
    if-ge v7, v6, :cond_18

    .line 334
    .line 335
    aget-object v10, v0, v7

    .line 336
    .line 337
    sget-boolean v11, LV90;->W0:Z

    .line 338
    .line 339
    if-eqz v11, :cond_8

    .line 340
    .line 341
    new-instance v11, Ljava/lang/StringBuilder;

    .line 342
    .line 343
    const-string v12, "data["

    .line 344
    .line 345
    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 346
    .line 347
    .line 348
    const/4 v12, 0x1

    .line 349
    add-int/lit8 v13, v9, 0x1

    .line 350
    .line 351
    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 352
    .line 353
    .line 354
    const-string v9, "] <-- "

    .line 355
    .line 356
    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 357
    .line 358
    .line 359
    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 360
    .line 361
    .line 362
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 363
    .line 364
    .line 365
    move-result-object v9

    .line 366
    invoke-static {v14, v9}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 367
    .line 368
    .line 369
    move v9, v13

    .line 370
    :cond_8
    check-cast v10, Ljava/util/Map;

    .line 371
    .line 372
    const-string v11, "SubDownloadLink"

    .line 373
    .line 374
    invoke-interface {v10, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 375
    .line 376
    .line 377
    move-result-object v11

    .line 378
    check-cast v11, Ljava/lang/String;

    .line 379
    .line 380
    if-nez v11, :cond_b

    .line 381
    .line 382
    :cond_9
    :goto_5
    move-object/from16 v16, v4

    .line 383
    .line 384
    move-object v12, v5

    .line 385
    :cond_a
    :goto_6
    const/4 v3, 0x1

    .line 386
    goto/16 :goto_b

    .line 387
    .line 388
    :cond_b
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 389
    .line 390
    .line 391
    move-result-object v12

    .line 392
    :cond_c
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    .line 393
    .line 394
    .line 395
    move-result v13

    .line 396
    if-eqz v13, :cond_d

    .line 397
    .line 398
    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 399
    .line 400
    .line 401
    move-result-object v13

    .line 402
    check-cast v13, Lbu0;

    .line 403
    .line 404
    iget-object v13, v13, Lbu0;->x:Ljava/lang/String;

    .line 405
    .line 406
    invoke-virtual {v11, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 407
    .line 408
    .line 409
    move-result v13

    .line 410
    if-eqz v13, :cond_c

    .line 411
    .line 412
    goto :goto_5

    .line 413
    :cond_d
    const-string v12, "MatchedBy"

    .line 414
    .line 415
    invoke-interface {v10, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 416
    .line 417
    .line 418
    move-result-object v12

    .line 419
    check-cast v12, Ljava/lang/String;

    .line 420
    .line 421
    if-nez v12, :cond_e

    .line 422
    .line 423
    sget-boolean v10, LV90;->W0:Z

    .line 424
    .line 425
    if-eqz v10, :cond_9

    .line 426
    .line 427
    const-string v10, "No \'MatchedBy\' returned."

    .line 428
    .line 429
    invoke-static {v14, v10}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 430
    .line 431
    .line 432
    goto :goto_5

    .line 433
    :cond_e
    new-instance v13, Lbu0;

    .line 434
    .line 435
    invoke-direct {v13}, Lbu0;-><init>()V

    .line 436
    .line 437
    .line 438
    const-string v15, "Unknown \'QueryNumber\' "

    .line 439
    .line 440
    move-object/from16 v16, v4

    .line 441
    .line 442
    const-string v3, "QueryNumber"

    .line 443
    .line 444
    invoke-virtual {v12}, Ljava/lang/String;->hashCode()I

    .line 445
    .line 446
    .line 447
    move-result v18

    .line 448
    sparse-switch v18, :sswitch_data_0

    .line 449
    .line 450
    .line 451
    :goto_7
    move-object/from16 v4, v16

    .line 452
    .line 453
    :goto_8
    const/16 v18, -0x1

    .line 454
    .line 455
    goto :goto_9

    .line 456
    :sswitch_0
    const-string v4, "fulltext"

    .line 457
    .line 458
    invoke-virtual {v12, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 459
    .line 460
    .line 461
    move-result v4

    .line 462
    if-nez v4, :cond_f

    .line 463
    .line 464
    goto :goto_7

    .line 465
    :cond_f
    move-object/from16 v4, v16

    .line 466
    .line 467
    const/16 v18, 0x2

    .line 468
    .line 469
    goto :goto_9

    .line 470
    :sswitch_1
    invoke-virtual {v12, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 471
    .line 472
    .line 473
    move-result v4

    .line 474
    if-nez v4, :cond_10

    .line 475
    .line 476
    goto :goto_7

    .line 477
    :cond_10
    move-object/from16 v4, v16

    .line 478
    .line 479
    const/16 v18, 0x1

    .line 480
    .line 481
    goto :goto_9

    .line 482
    :sswitch_2
    move-object/from16 v4, v16

    .line 483
    .line 484
    invoke-virtual {v12, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 485
    .line 486
    .line 487
    move-result v16

    .line 488
    if-nez v16, :cond_11

    .line 489
    .line 490
    goto :goto_8

    .line 491
    :cond_11
    const/16 v18, 0x0

    .line 492
    .line 493
    :goto_9
    packed-switch v18, :pswitch_data_0

    .line 494
    .line 495
    .line 496
    sget-boolean v3, LV90;->W0:Z

    .line 497
    .line 498
    if-eqz v3, :cond_9

    .line 499
    .line 500
    const-string v3, "Unknown \'MatchedBy\' = "

    .line 501
    .line 502
    invoke-virtual {v3, v12}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 503
    .line 504
    .line 505
    move-result-object v3

    .line 506
    invoke-static {v14, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 507
    .line 508
    .line 509
    goto :goto_5

    .line 510
    :pswitch_0
    invoke-interface {v10, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 511
    .line 512
    .line 513
    move-result-object v3

    .line 514
    move-object/from16 v16, v4

    .line 515
    .line 516
    move-object v12, v5

    .line 517
    const-wide/16 v4, -0x1

    .line 518
    .line 519
    invoke-static {v4, v5, v3}, Lcom/mxtech/subtitle/service/b;->w(JLjava/lang/Object;)J

    .line 520
    .line 521
    .line 522
    move-result-wide v3

    .line 523
    long-to-int v4, v3

    .line 524
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    .line 525
    .line 526
    .line 527
    move-result v3

    .line 528
    if-ne v4, v3, :cond_12

    .line 529
    .line 530
    iput-object v2, v13, Lbu0;->k:Ljava/lang/String;

    .line 531
    .line 532
    goto/16 :goto_a

    .line 533
    .line 534
    :cond_12
    const-string v3, " for total "

    .line 535
    .line 536
    invoke-static {v4, v15, v3}, LD2;->f(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 537
    .line 538
    .line 539
    move-result-object v3

    .line 540
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    .line 541
    .line 542
    .line 543
    move-result v4

    .line 544
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 545
    .line 546
    .line 547
    const-string v4, "+1 requests."

    .line 548
    .line 549
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 550
    .line 551
    .line 552
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 553
    .line 554
    .line 555
    move-result-object v3

    .line 556
    invoke-static {v14, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 557
    .line 558
    .line 559
    goto :goto_a

    .line 560
    :pswitch_1
    move-object/from16 v16, v4

    .line 561
    .line 562
    move-object v12, v5

    .line 563
    invoke-virtual {v8}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 564
    .line 565
    .line 566
    move-result-object v3

    .line 567
    :cond_13
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 568
    .line 569
    .line 570
    move-result v4

    .line 571
    if-eqz v4, :cond_15

    .line 572
    .line 573
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 574
    .line 575
    .line 576
    move-result-object v4

    .line 577
    check-cast v4, Lcom/mxtech/subtitle/service/b$e;

    .line 578
    .line 579
    iget-object v5, v4, Lcom/mxtech/subtitle/service/b$e;->b:Ljava/lang/String;

    .line 580
    .line 581
    if-eqz v5, :cond_13

    .line 582
    .line 583
    const-string v15, "MovieHash"

    .line 584
    .line 585
    invoke-interface {v10, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 586
    .line 587
    .line 588
    move-result-object v15

    .line 589
    check-cast v15, Ljava/lang/String;

    .line 590
    .line 591
    invoke-virtual {v5, v15}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 592
    .line 593
    .line 594
    move-result v5

    .line 595
    if-eqz v5, :cond_13

    .line 596
    .line 597
    iget-object v3, v4, Lcom/mxtech/subtitle/service/b$e;->a:LPW;

    .line 598
    .line 599
    iput-object v3, v13, Lbu0;->e:LPW;

    .line 600
    .line 601
    goto :goto_a

    .line 602
    :pswitch_2
    move-object/from16 v16, v4

    .line 603
    .line 604
    move-object v12, v5

    .line 605
    invoke-interface {v10, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 606
    .line 607
    .line 608
    move-result-object v3

    .line 609
    const-wide/16 v4, -0x1

    .line 610
    .line 611
    invoke-static {v4, v5, v3}, Lcom/mxtech/subtitle/service/b;->w(JLjava/lang/Object;)J

    .line 612
    .line 613
    .line 614
    move-result-wide v3

    .line 615
    long-to-int v4, v3

    .line 616
    if-ltz v4, :cond_14

    .line 617
    .line 618
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    .line 619
    .line 620
    .line 621
    move-result v3

    .line 622
    if-ge v4, v3, :cond_14

    .line 623
    .line 624
    invoke-virtual {v8, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 625
    .line 626
    .line 627
    move-result-object v3

    .line 628
    check-cast v3, Lcom/mxtech/subtitle/service/b$e;

    .line 629
    .line 630
    iget-object v3, v3, Lcom/mxtech/subtitle/service/b$e;->a:LPW;

    .line 631
    .line 632
    iput-object v3, v13, Lbu0;->e:LPW;

    .line 633
    .line 634
    goto :goto_a

    .line 635
    :cond_14
    const-string v3, " among total "

    .line 636
    .line 637
    invoke-static {v4, v15, v3}, LD2;->f(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 638
    .line 639
    .line 640
    move-result-object v3

    .line 641
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    .line 642
    .line 643
    .line 644
    move-result v4

    .line 645
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 646
    .line 647
    .line 648
    const-string v4, " moviehash/tag requests."

    .line 649
    .line 650
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 651
    .line 652
    .line 653
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 654
    .line 655
    .line 656
    move-result-object v3

    .line 657
    invoke-static {v14, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 658
    .line 659
    .line 660
    :cond_15
    :goto_a
    iget-object v3, v13, Lbu0;->e:LPW;

    .line 661
    .line 662
    if-nez v3, :cond_16

    .line 663
    .line 664
    iget-object v3, v13, Lbu0;->k:Ljava/lang/String;

    .line 665
    .line 666
    if-nez v3, :cond_16

    .line 667
    .line 668
    sget-boolean v3, LV90;->W0:Z

    .line 669
    .line 670
    if-eqz v3, :cond_a

    .line 671
    .line 672
    const-string v3, "No matching requestModify found"

    .line 673
    .line 674
    invoke-static {v14, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 675
    .line 676
    .line 677
    goto/16 :goto_6

    .line 678
    .line 679
    :cond_16
    const-string v3, "opensubtitles.org"

    .line 680
    .line 681
    iput-object v3, v13, Lbu0;->d:Ljava/lang/String;

    .line 682
    .line 683
    const-string v3, "SubFileName"

    .line 684
    .line 685
    invoke-interface {v10, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 686
    .line 687
    .line 688
    move-result-object v3

    .line 689
    check-cast v3, Ljava/lang/String;

    .line 690
    .line 691
    iput-object v3, v13, Lbu0;->n:Ljava/lang/String;

    .line 692
    .line 693
    const-string v3, "SubSize"

    .line 694
    .line 695
    invoke-interface {v10, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 696
    .line 697
    .line 698
    move-result-object v3

    .line 699
    const-wide/16 v4, 0x0

    .line 700
    .line 701
    invoke-static {v4, v5, v3}, Lcom/mxtech/subtitle/service/b;->w(JLjava/lang/Object;)J

    .line 702
    .line 703
    .line 704
    move-result-wide v3

    .line 705
    long-to-int v4, v3

    .line 706
    iput v4, v13, Lbu0;->q:I

    .line 707
    .line 708
    const-string v3, "SubRating"

    .line 709
    .line 710
    invoke-interface {v10, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 711
    .line 712
    .line 713
    move-result-object v3

    .line 714
    invoke-static {v3}, Lcom/mxtech/subtitle/service/b;->v(Ljava/lang/Object;)D

    .line 715
    .line 716
    .line 717
    move-result-wide v3

    .line 718
    iput-wide v3, v13, Lbu0;->r:D

    .line 719
    .line 720
    iput-object v11, v13, Lbu0;->x:Ljava/lang/String;

    .line 721
    .line 722
    const-string v3, "IDSubtitleFile"

    .line 723
    .line 724
    invoke-interface {v10, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 725
    .line 726
    .line 727
    move-result-object v3

    .line 728
    check-cast v3, Ljava/lang/String;

    .line 729
    .line 730
    iput-object v3, v13, Lbu0;->y:Ljava/lang/String;

    .line 731
    .line 732
    const-string v3, "SubLanguageID"

    .line 733
    .line 734
    invoke-interface {v10, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 735
    .line 736
    .line 737
    move-result-object v3

    .line 738
    check-cast v3, Ljava/lang/String;

    .line 739
    .line 740
    if-eqz v3, :cond_17

    .line 741
    .line 742
    invoke-static {v3}, Lcom/mxtech/subtitle/service/b;->D(Ljava/lang/String;)Ljava/util/Locale;

    .line 743
    .line 744
    .line 745
    move-result-object v3

    .line 746
    iput-object v3, v13, Lbu0;->p:Ljava/util/Locale;

    .line 747
    .line 748
    :cond_17
    invoke-virtual {v1, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 749
    .line 750
    .line 751
    goto/16 :goto_6

    .line 752
    .line 753
    :goto_b
    add-int/2addr v7, v3

    .line 754
    move-object v5, v12

    .line 755
    move-object/from16 v4, v16

    .line 756
    .line 757
    const/4 v3, 0x2

    .line 758
    goto/16 :goto_4

    .line 759
    .line 760
    :cond_18
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 761
    .line 762
    .line 763
    move-result v0

    .line 764
    new-array v0, v0, [Lbu0;

    .line 765
    .line 766
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 767
    .line 768
    .line 769
    move-result-object v0

    .line 770
    check-cast v0, [Lbu0;

    .line 771
    .line 772
    return-object v0

    .line 773
    :cond_19
    const/4 v0, 0x0

    .line 774
    new-array v0, v0, [Lbu0;

    .line 775
    .line 776
    return-object v0

    .line 777
    :sswitch_data_0
    .sparse-switch
        0x1bf9a -> :sswitch_2
        0x46d1e83e -> :sswitch_1
        0x4f64883c -> :sswitch_0
    .end sparse-switch

    .line 778
    .line 779
    .line 780
    .line 781
    .line 782
    .line 783
    .line 784
    .line 785
    .line 786
    .line 787
    .line 788
    .line 789
    .line 790
    .line 791
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final F(Lcom/mxtech/widget/DecorEditText;Lcom/mxtech/widget/DecorEditText;)V
    .locals 4

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    const-string v0, "^[\\w-]+$"

    .line 5
    .line 6
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    const v2, 0x7f12055a

    .line 15
    .line 16
    .line 17
    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    const/4 v2, 0x2

    .line 22
    const/16 v3, 0x14

    .line 23
    .line 24
    invoke-virtual {p1, v2, v3, v0, v1}, Lcom/mxtech/widget/DecorEditText;->u(IILjava/util/regex/Pattern;Ljava/lang/String;)V

    .line 25
    .line 26
    .line 27
    const/4 p1, 0x1

    .line 28
    const/16 v0, 0x40

    .line 29
    .line 30
    const/4 v1, 0x0

    .line 31
    invoke-virtual {p2, p1, v0, v1, v1}, Lcom/mxtech/widget/DecorEditText;->u(IILjava/util/regex/Pattern;Ljava/lang/String;)V

    .line 32
    .line 33
    .line 34
    return-void
.end method

.method public final a(LPW;LYt0;)Z
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lcom/mxtech/subtitle/service/b;->A(LPW;)Lcom/mxtech/subtitle/service/b$d;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    invoke-virtual {p0, p2}, Lcom/mxtech/subtitle/service/b;->B(LYt0;)Lcom/mxtech/subtitle/service/b$f;

    .line 6
    .line 7
    .line 8
    move-result-object p2

    .line 9
    invoke-static {p1, p2}, Lcom/mxtech/subtitle/service/b;->k(Lcom/mxtech/subtitle/service/b$d;Lcom/mxtech/subtitle/service/b$f;)Z

    .line 10
    .line 11
    .line 12
    move-result p1

    .line 13
    return p1
.end method

.method public final b(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V
    .locals 11

    .line 1
    const/4 v0, 0x0

    .line 2
    const/4 v1, 0x1

    .line 3
    :try_start_0
    invoke-static {p1, p2}, Lcom/mxtech/subtitle/service/b;->u(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catch Lcom/mxtech/subtitle/service/SubtitleService$SubtitleServiceException; {:try_start_0 .. :try_end_0} :catch_0

    .line 4
    .line 5
    .line 6
    goto/16 :goto_a

    .line 7
    .line 8
    :catch_0
    const-string p2, ""

    .line 9
    .line 10
    const-string v2, "MX.OpenSubtitles"

    .line 11
    .line 12
    new-array v3, v1, [Ljava/lang/Object;

    .line 13
    .line 14
    aput-object p3, v3, v0

    .line 15
    .line 16
    new-instance v4, Ljava/util/HashMap;

    .line 17
    .line 18
    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    .line 19
    .line 20
    .line 21
    const/16 v5, 0x64

    .line 22
    .line 23
    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object v5

    .line 27
    const-string v6, "limit"

    .line 28
    .line 29
    invoke-virtual {v4, v6, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 30
    .line 31
    .line 32
    const-string v5, "DownloadSubtitles"

    .line 33
    .line 34
    const/4 v6, 0x2

    .line 35
    new-array v6, v6, [Ljava/lang/Object;

    .line 36
    .line 37
    aput-object v3, v6, v0

    .line 38
    .line 39
    aput-object v4, v6, v1

    .line 40
    .line 41
    invoke-static {v1, v5, v6}, Lcom/mxtech/subtitle/service/b;->r(ILjava/lang/String;[Ljava/lang/Object;)Ljava/util/Map;

    .line 42
    .line 43
    .line 44
    move-result-object v3

    .line 45
    const-string v4, "data"

    .line 46
    .line 47
    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 48
    .line 49
    .line 50
    move-result-object v3

    .line 51
    instance-of v5, v3, [Ljava/lang/Object;

    .line 52
    .line 53
    if-eqz v5, :cond_3

    .line 54
    .line 55
    check-cast v3, [Ljava/lang/Object;

    .line 56
    .line 57
    array-length v5, v3

    .line 58
    const/4 v6, 0x0

    .line 59
    :goto_0
    if-ge v6, v5, :cond_3

    .line 60
    .line 61
    aget-object v7, v3, v6

    .line 62
    .line 63
    check-cast v7, Ljava/util/Map;

    .line 64
    .line 65
    const-string v8, "idsubtitlefile"

    .line 66
    .line 67
    invoke-interface {v7, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 68
    .line 69
    .line 70
    move-result-object v8

    .line 71
    check-cast v8, Ljava/lang/String;

    .line 72
    .line 73
    invoke-interface {v7, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 74
    .line 75
    .line 76
    move-result-object v7

    .line 77
    check-cast v7, Ljava/lang/String;

    .line 78
    .line 79
    invoke-virtual {v8, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 80
    .line 81
    .line 82
    move-result v8

    .line 83
    if-eqz v8, :cond_2

    .line 84
    .line 85
    const/4 v8, 0x0

    .line 86
    :try_start_1
    invoke-static {v7, v0}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    .line 87
    .line 88
    .line 89
    move-result-object v7

    .line 90
    new-instance v9, Ljava/io/ByteArrayInputStream;

    .line 91
    .line 92
    invoke-direct {v9, v7}, Ljava/io/ByteArrayInputStream;-><init>([B)V
    :try_end_1
    .catch Ljava/util/zip/ZipException; {:try_start_1 .. :try_end_1} :catch_a
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_9
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_8
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    .line 93
    .line 94
    .line 95
    :try_start_2
    new-instance v7, Ljava/util/zip/GZIPInputStream;

    .line 96
    .line 97
    invoke-direct {v7, v9}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_2
    .catch Ljava/util/zip/ZipException; {:try_start_2 .. :try_end_2} :catch_7
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_6
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_2} :catch_5
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 98
    .line 99
    .line 100
    :try_start_3
    invoke-static {p1}, Lcom/mxtech/io/Files;->E(Ljava/io/File;)Ljava/io/OutputStream;

    .line 101
    .line 102
    .line 103
    move-result-object v8
    :try_end_3
    .catch Ljava/util/zip/ZipException; {:try_start_3 .. :try_end_3} :catch_4
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_3
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 104
    const/16 v10, 0x2000

    .line 105
    .line 106
    :try_start_4
    new-array v10, v10, [B

    .line 107
    .line 108
    invoke-static {v7, v8, v10}, LfN0;->m(Ljava/io/InputStream;Ljava/io/OutputStream;[B)V

    .line 109
    .line 110
    .line 111
    invoke-virtual {v8}, Ljava/io/OutputStream;->flush()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 112
    .line 113
    .line 114
    :try_start_5
    invoke-virtual {v8}, Ljava/io/OutputStream;->close()V
    :try_end_5
    .catch Ljava/util/zip/ZipException; {:try_start_5 .. :try_end_5} :catch_4
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_3
    .catch Ljava/lang/IllegalArgumentException; {:try_start_5 .. :try_end_5} :catch_2
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 115
    .line 116
    .line 117
    :try_start_6
    invoke-virtual {v9}, Ljava/io/ByteArrayInputStream;->close()V

    .line 118
    .line 119
    .line 120
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_1

    .line 121
    .line 122
    .line 123
    goto/16 :goto_9

    .line 124
    .line 125
    :catch_1
    move-exception v7

    .line 126
    invoke-static {v2, p2, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 127
    .line 128
    .line 129
    goto/16 :goto_9

    .line 130
    .line 131
    :catchall_0
    move-exception p1

    .line 132
    :goto_1
    move-object v8, v9

    .line 133
    goto :goto_5

    .line 134
    :catch_2
    move-exception p1

    .line 135
    move-object v8, v7

    .line 136
    goto :goto_2

    .line 137
    :catch_3
    move-exception p1

    .line 138
    move-object v8, v7

    .line 139
    goto :goto_3

    .line 140
    :catch_4
    move-exception p1

    .line 141
    move-object v8, v7

    .line 142
    goto :goto_4

    .line 143
    :catchall_1
    move-exception p1

    .line 144
    :try_start_7
    invoke-virtual {v8}, Ljava/io/OutputStream;->close()V

    .line 145
    .line 146
    .line 147
    throw p1
    :try_end_7
    .catch Ljava/util/zip/ZipException; {:try_start_7 .. :try_end_7} :catch_4
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_3
    .catch Ljava/lang/IllegalArgumentException; {:try_start_7 .. :try_end_7} :catch_2
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 148
    :catchall_2
    move-exception p1

    .line 149
    move-object v7, v8

    .line 150
    goto :goto_1

    .line 151
    :catch_5
    move-exception p1

    .line 152
    goto :goto_2

    .line 153
    :catch_6
    move-exception p1

    .line 154
    goto :goto_3

    .line 155
    :catch_7
    move-exception p1

    .line 156
    goto :goto_4

    .line 157
    :catchall_3
    move-exception p1

    .line 158
    move-object v7, v8

    .line 159
    goto :goto_5

    .line 160
    :catch_8
    move-exception p1

    .line 161
    move-object v9, v8

    .line 162
    goto :goto_2

    .line 163
    :catch_9
    move-exception p1

    .line 164
    move-object v9, v8

    .line 165
    goto :goto_3

    .line 166
    :catch_a
    move-exception p1

    .line 167
    move-object v9, v8

    .line 168
    goto :goto_4

    .line 169
    :goto_2
    :try_start_8
    invoke-static {v2, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 170
    .line 171
    .line 172
    new-instance p3, Lcom/mxtech/subtitle/service/SubtitleService$LocalException;

    .line 173
    .line 174
    invoke-direct {p3, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    .line 175
    .line 176
    .line 177
    throw p3

    .line 178
    :goto_3
    invoke-static {v2, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 179
    .line 180
    .line 181
    new-instance p3, Lcom/mxtech/subtitle/service/SubtitleService$SubtitleFileWriteException;

    .line 182
    .line 183
    invoke-direct {p3, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    .line 184
    .line 185
    .line 186
    throw p3

    .line 187
    :goto_4
    invoke-static {v2, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 188
    .line 189
    .line 190
    new-instance p3, Lcom/mxtech/subtitle/service/SubtitleService$ServerDataFormatException;

    .line 191
    .line 192
    invoke-direct {p3, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    .line 193
    .line 194
    .line 195
    throw p3
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    .line 196
    :goto_5
    if-eqz v8, :cond_0

    .line 197
    .line 198
    :try_start_9
    invoke-virtual {v8}, Ljava/io/ByteArrayInputStream;->close()V

    .line 199
    .line 200
    .line 201
    goto :goto_6

    .line 202
    :catch_b
    move-exception p3

    .line 203
    goto :goto_7

    .line 204
    :cond_0
    :goto_6
    if-eqz v7, :cond_1

    .line 205
    .line 206
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_b

    .line 207
    .line 208
    .line 209
    goto :goto_8

    .line 210
    :goto_7
    invoke-static {v2, p2, p3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 211
    .line 212
    .line 213
    :cond_1
    :goto_8
    throw p1

    .line 214
    :cond_2
    :goto_9
    add-int/2addr v6, v1

    .line 215
    goto/16 :goto_0

    .line 216
    .line 217
    :cond_3
    :goto_a
    return-void
.end method

.method public final c(Ljava/lang/String;)Z
    .locals 2

    .line 1
    invoke-static {p1}, Lcu0;->h(Ljava/lang/String;)I

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    const/4 v0, 0x1

    .line 6
    if-eqz p1, :cond_0

    .line 7
    .line 8
    if-eq p1, v0, :cond_0

    .line 9
    .line 10
    const/4 v1, 0x2

    .line 11
    if-eq p1, v1, :cond_0

    .line 12
    .line 13
    const/4 v1, 0x3

    .line 14
    if-eq p1, v1, :cond_0

    .line 15
    .line 16
    const/4 v1, 0x4

    .line 17
    if-eq p1, v1, :cond_0

    .line 18
    .line 19
    const/4 v1, 0x6

    .line 20
    if-eq p1, v1, :cond_0

    .line 21
    .line 22
    const/4 v1, 0x7

    .line 23
    if-eq p1, v1, :cond_0

    .line 24
    .line 25
    const/4 p1, 0x0

    .line 26
    return p1

    .line 27
    :cond_0
    return v0
.end method

.method public final d(LPW;LYt0;ILjava/lang/String;)V
    .locals 7

    .line 1
    const/4 v0, 0x0

    .line 2
    const/4 v1, 0x1

    .line 3
    invoke-virtual {p0, p1}, Lcom/mxtech/subtitle/service/b;->A(LPW;)Lcom/mxtech/subtitle/service/b$d;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {p0, p2}, Lcom/mxtech/subtitle/service/b;->B(LYt0;)Lcom/mxtech/subtitle/service/b$f;

    .line 8
    .line 9
    .line 10
    move-result-object p2

    .line 11
    iget-wide v2, p2, Lcom/mxtech/subtitle/service/b$f;->a:J

    .line 12
    .line 13
    const-wide/16 v4, 0x0

    .line 14
    .line 15
    cmp-long v6, v2, v4

    .line 16
    .line 17
    if-nez v6, :cond_1

    .line 18
    .line 19
    invoke-static {p1, p2}, Lcom/mxtech/subtitle/service/b;->k(Lcom/mxtech/subtitle/service/b$d;Lcom/mxtech/subtitle/service/b$f;)Z

    .line 20
    .line 21
    .line 22
    move-result p1

    .line 23
    if-eqz p1, :cond_0

    .line 24
    .line 25
    iget-wide v2, p2, Lcom/mxtech/subtitle/service/b$f;->a:J

    .line 26
    .line 27
    cmp-long p1, v2, v4

    .line 28
    .line 29
    if-eqz p1, :cond_0

    .line 30
    .line 31
    goto :goto_0

    .line 32
    :cond_0
    new-instance p1, Lcom/mxtech/subtitle/service/SubtitleService$SubtitleNotFoundException;

    .line 33
    .line 34
    invoke-direct {p1}, Lcom/mxtech/subtitle/service/SubtitleService$SubtitleNotFoundException;-><init>()V

    .line 35
    .line 36
    .line 37
    throw p1

    .line 38
    :cond_1
    :goto_0
    new-instance p1, Ljava/util/HashMap;

    .line 39
    .line 40
    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    .line 41
    .line 42
    .line 43
    iget-wide v2, p2, Lcom/mxtech/subtitle/service/b$f;->a:J

    .line 44
    .line 45
    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    .line 46
    .line 47
    .line 48
    move-result-object v2

    .line 49
    const-string v3, "idsubtitle"

    .line 50
    .line 51
    invoke-virtual {p1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 52
    .line 53
    .line 54
    if-ge p3, v1, :cond_2

    .line 55
    .line 56
    const/4 v2, 0x1

    .line 57
    goto :goto_1

    .line 58
    :cond_2
    move v2, p3

    .line 59
    :goto_1
    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object v2

    .line 63
    const-string v4, "score"

    .line 64
    .line 65
    invoke-virtual {p1, v4, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 66
    .line 67
    .line 68
    const-string v2, "SubtitlesVote"

    .line 69
    .line 70
    new-array v4, v1, [Ljava/lang/Object;

    .line 71
    .line 72
    aput-object p1, v4, v0

    .line 73
    .line 74
    invoke-static {v1, v2, v4}, Lcom/mxtech/subtitle/service/b;->r(ILjava/lang/String;[Ljava/lang/Object;)Ljava/util/Map;

    .line 75
    .line 76
    .line 77
    if-eqz p4, :cond_4

    .line 78
    .line 79
    invoke-virtual {p4}, Ljava/lang/String;->length()I

    .line 80
    .line 81
    .line 82
    move-result v2

    .line 83
    if-lez v2, :cond_4

    .line 84
    .line 85
    invoke-virtual {p1}, Ljava/util/HashMap;->clear()V

    .line 86
    .line 87
    .line 88
    iget-wide v4, p2, Lcom/mxtech/subtitle/service/b$f;->a:J

    .line 89
    .line 90
    invoke-static {v4, v5}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    .line 91
    .line 92
    .line 93
    move-result-object p2

    .line 94
    invoke-virtual {p1, v3, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 95
    .line 96
    .line 97
    const-string p2, "comment"

    .line 98
    .line 99
    invoke-virtual {p1, p2, p4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 100
    .line 101
    .line 102
    if-nez p3, :cond_3

    .line 103
    .line 104
    const-string p2, "badsubtitle"

    .line 105
    .line 106
    const-string p3, "1"

    .line 107
    .line 108
    invoke-virtual {p1, p2, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 109
    .line 110
    .line 111
    :cond_3
    const-string p2, "AddComment"

    .line 112
    .line 113
    new-array p3, v1, [Ljava/lang/Object;

    .line 114
    .line 115
    aput-object p1, p3, v0

    .line 116
    .line 117
    invoke-static {v1, p2, p3}, Lcom/mxtech/subtitle/service/b;->r(ILjava/lang/String;[Ljava/lang/Object;)Ljava/util/Map;

    .line 118
    .line 119
    .line 120
    :cond_4
    return-void
.end method

.method public final e(LPW;Ljava/lang/String;III)J
    .locals 5

    .line 1
    const/4 v0, 0x0

    .line 2
    const/4 v1, 0x1

    .line 3
    const/16 v2, 0x20

    .line 4
    .line 5
    if-lez p4, :cond_0

    .line 6
    .line 7
    new-instance v3, Ljava/lang/StringBuilder;

    .line 8
    .line 9
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 10
    .line 11
    .line 12
    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 13
    .line 14
    .line 15
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 16
    .line 17
    .line 18
    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 19
    .line 20
    .line 21
    move-result-object p4

    .line 22
    new-array v4, v1, [Ljava/lang/Object;

    .line 23
    .line 24
    aput-object p4, v4, v0

    .line 25
    .line 26
    const-string p4, "S%02d"

    .line 27
    .line 28
    invoke-static {p4, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object p4

    .line 32
    invoke-virtual {v3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 33
    .line 34
    .line 35
    goto :goto_0

    .line 36
    :cond_0
    const/4 v3, 0x0

    .line 37
    :goto_0
    if-ltz p5, :cond_2

    .line 38
    .line 39
    if-nez v3, :cond_1

    .line 40
    .line 41
    new-instance v3, Ljava/lang/StringBuilder;

    .line 42
    .line 43
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 44
    .line 45
    .line 46
    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 47
    .line 48
    .line 49
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 50
    .line 51
    .line 52
    :cond_1
    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 53
    .line 54
    .line 55
    move-result-object p4

    .line 56
    new-array p5, v1, [Ljava/lang/Object;

    .line 57
    .line 58
    aput-object p4, p5, v0

    .line 59
    .line 60
    const-string p4, "E%02d"

    .line 61
    .line 62
    invoke-static {p4, p5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 63
    .line 64
    .line 65
    move-result-object p4

    .line 66
    invoke-virtual {v3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 67
    .line 68
    .line 69
    :cond_2
    if-eqz v3, :cond_3

    .line 70
    .line 71
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 72
    .line 73
    .line 74
    move-result-object p2

    .line 75
    :cond_3
    invoke-virtual {p0, p1}, Lcom/mxtech/subtitle/service/b;->A(LPW;)Lcom/mxtech/subtitle/service/b$d;

    .line 76
    .line 77
    .line 78
    move-result-object p1

    .line 79
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 80
    .line 81
    .line 82
    new-instance p4, LP6;

    .line 83
    .line 84
    const/4 p5, 0x2

    .line 85
    invoke-direct {p4, p5}, Loq0;-><init>(I)V

    .line 86
    .line 87
    .line 88
    const-string p5, "moviename"

    .line 89
    .line 90
    invoke-virtual {p4, p5, p2}, Loq0;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 91
    .line 92
    .line 93
    const-string p2, "movieyear"

    .line 94
    .line 95
    invoke-static {p3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    .line 96
    .line 97
    .line 98
    move-result-object p3

    .line 99
    invoke-virtual {p4, p2, p3}, Loq0;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 100
    .line 101
    .line 102
    new-array p2, v1, [Ljava/lang/Object;

    .line 103
    .line 104
    aput-object p4, p2, v0

    .line 105
    .line 106
    const-string p3, "InsertMovie"

    .line 107
    .line 108
    invoke-static {v1, p3, p2}, Lcom/mxtech/subtitle/service/b;->r(ILjava/lang/String;[Ljava/lang/Object;)Ljava/util/Map;

    .line 109
    .line 110
    .line 111
    move-result-object p2

    .line 112
    const-string p3, "id"

    .line 113
    .line 114
    invoke-interface {p2, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 115
    .line 116
    .line 117
    move-result-object p2

    .line 118
    invoke-static {p2}, Lcom/mxtech/subtitle/service/b;->y(Ljava/lang/Object;)J

    .line 119
    .line 120
    .line 121
    move-result-wide p2

    .line 122
    iput-wide p2, p1, Lcom/mxtech/subtitle/service/b$d;->a:J

    .line 123
    .line 124
    const-wide/16 p4, 0x0

    .line 125
    .line 126
    cmp-long v2, p2, p4

    .line 127
    .line 128
    if-eqz v2, :cond_5

    .line 129
    .line 130
    if-eqz v2, :cond_4

    .line 131
    .line 132
    new-instance p4, Ljava/util/HashMap;

    .line 133
    .line 134
    invoke-direct {p4}, Ljava/util/HashMap;-><init>()V

    .line 135
    .line 136
    .line 137
    invoke-virtual {p1, p4}, Lcom/mxtech/subtitle/service/b$d;->a(Ljava/util/HashMap;)V

    .line 138
    .line 139
    .line 140
    iget-wide v2, p1, Lcom/mxtech/subtitle/service/b$d;->a:J

    .line 141
    .line 142
    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    .line 143
    .line 144
    .line 145
    move-result-object p1

    .line 146
    const-string p5, "imdbid"

    .line 147
    .line 148
    invoke-virtual {p4, p5, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 149
    .line 150
    .line 151
    new-array p1, v1, [Ljava/lang/Object;

    .line 152
    .line 153
    aput-object p4, p1, v0

    .line 154
    .line 155
    new-array p4, v1, [Ljava/lang/Object;

    .line 156
    .line 157
    aput-object p1, p4, v0

    .line 158
    .line 159
    const-string p1, "InsertMovieHash"

    .line 160
    .line 161
    invoke-static {v1, p1, p4}, Lcom/mxtech/subtitle/service/b;->r(ILjava/lang/String;[Ljava/lang/Object;)Ljava/util/Map;

    .line 162
    .line 163
    .line 164
    return-wide p2

    .line 165
    :cond_4
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 166
    .line 167
    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    .line 168
    .line 169
    .line 170
    throw p1

    .line 171
    :cond_5
    new-instance p1, Lcom/mxtech/subtitle/service/SubtitleService$ServerDataFormatException;

    .line 172
    .line 173
    const-string p2, "New movie id returned 0."

    .line 174
    .line 175
    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 176
    .line 177
    .line 178
    throw p1
.end method

.method public final f(LPW;)Ljava/util/List;
    .locals 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "LPW;",
            ")",
            "Ljava/util/List<",
            "LJ30;",
            ">;"
        }
    .end annotation

    .line 1
    const/4 v0, 0x0

    .line 2
    const/4 v1, 0x1

    .line 3
    invoke-virtual/range {p0 .. p1}, Lcom/mxtech/subtitle/service/b;->A(LPW;)Lcom/mxtech/subtitle/service/b$d;

    .line 4
    .line 5
    .line 6
    move-result-object v2

    .line 7
    iget-object v3, v2, Lcom/mxtech/subtitle/service/b$d;->b:LPW;

    .line 8
    .line 9
    invoke-virtual {v3}, LPW;->f()Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object v4

    .line 13
    iget-object v2, v2, Lcom/mxtech/subtitle/service/b$d;->c:Lcom/mxtech/subtitle/service/b;

    .line 14
    .line 15
    if-eqz v4, :cond_5

    .line 16
    .line 17
    new-instance v3, Ljava/util/LinkedList;

    .line 18
    .line 19
    invoke-direct {v3}, Ljava/util/LinkedList;-><init>()V

    .line 20
    .line 21
    .line 22
    new-array v5, v1, [Ljava/lang/Object;

    .line 23
    .line 24
    aput-object v4, v5, v0

    .line 25
    .line 26
    new-array v6, v1, [Ljava/lang/Object;

    .line 27
    .line 28
    aput-object v5, v6, v0

    .line 29
    .line 30
    const-string v5, "CheckMovieHash2"

    .line 31
    .line 32
    invoke-static {v1, v5, v6}, Lcom/mxtech/subtitle/service/b;->r(ILjava/lang/String;[Ljava/lang/Object;)Ljava/util/Map;

    .line 33
    .line 34
    .line 35
    move-result-object v5

    .line 36
    const-string v6, "data"

    .line 37
    .line 38
    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move-result-object v5

    .line 42
    instance-of v6, v5, Ljava/util/Map;

    .line 43
    .line 44
    if-eqz v6, :cond_6

    .line 45
    .line 46
    check-cast v5, Ljava/util/Map;

    .line 47
    .line 48
    invoke-interface {v5}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 49
    .line 50
    .line 51
    move-result-object v5

    .line 52
    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 53
    .line 54
    .line 55
    move-result-object v5

    .line 56
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 57
    .line 58
    .line 59
    move-result v6

    .line 60
    if-eqz v6, :cond_6

    .line 61
    .line 62
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 63
    .line 64
    .line 65
    move-result-object v6

    .line 66
    check-cast v6, Ljava/util/Map$Entry;

    .line 67
    .line 68
    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 69
    .line 70
    .line 71
    move-result-object v7

    .line 72
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 73
    .line 74
    .line 75
    instance-of v8, v7, Ljava/lang/String;

    .line 76
    .line 77
    const-wide/16 v9, 0x0

    .line 78
    .line 79
    if-eqz v8, :cond_0

    .line 80
    .line 81
    check-cast v7, Ljava/lang/String;

    .line 82
    .line 83
    invoke-virtual {v4, v7}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 84
    .line 85
    .line 86
    move-result v7

    .line 87
    goto :goto_1

    .line 88
    :cond_0
    :try_start_0
    invoke-static {v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    .line 89
    .line 90
    .line 91
    move-result-wide v11

    .line 92
    invoke-static {v9, v10, v7}, Lcom/mxtech/subtitle/service/b;->w(JLjava/lang/Object;)J

    .line 93
    .line 94
    .line 95
    move-result-wide v7
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 96
    cmp-long v13, v11, v7

    .line 97
    .line 98
    if-nez v13, :cond_1

    .line 99
    .line 100
    const/4 v7, 0x1

    .line 101
    goto :goto_1

    .line 102
    :catch_0
    nop

    .line 103
    :cond_1
    const/4 v7, 0x0

    .line 104
    :goto_1
    if-eqz v7, :cond_4

    .line 105
    .line 106
    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 107
    .line 108
    .line 109
    move-result-object v6

    .line 110
    instance-of v7, v6, [Ljava/lang/Object;

    .line 111
    .line 112
    if-eqz v7, :cond_4

    .line 113
    .line 114
    check-cast v6, [Ljava/lang/Object;

    .line 115
    .line 116
    array-length v7, v6

    .line 117
    const/4 v8, 0x0

    .line 118
    :goto_2
    if-ge v8, v7, :cond_4

    .line 119
    .line 120
    aget-object v11, v6, v8

    .line 121
    .line 122
    instance-of v12, v11, Ljava/util/Map;

    .line 123
    .line 124
    if-eqz v12, :cond_3

    .line 125
    .line 126
    check-cast v11, Ljava/util/Map;

    .line 127
    .line 128
    const-string v12, "MovieName"

    .line 129
    .line 130
    invoke-interface {v11, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 131
    .line 132
    .line 133
    move-result-object v12

    .line 134
    move-object/from16 v16, v12

    .line 135
    .line 136
    check-cast v16, Ljava/lang/String;

    .line 137
    .line 138
    const-string v12, "MovieImdbID"

    .line 139
    .line 140
    invoke-static {v9, v10, v11, v12}, Lcom/mxtech/subtitle/service/b;->x(JLjava/util/Map;Ljava/lang/String;)J

    .line 141
    .line 142
    .line 143
    move-result-wide v14

    .line 144
    cmp-long v12, v14, v9

    .line 145
    .line 146
    if-eqz v12, :cond_3

    .line 147
    .line 148
    if-eqz v16, :cond_3

    .line 149
    .line 150
    const-string v12, "SeriesEpisode"

    .line 151
    .line 152
    const-wide/16 v0, -0x1

    .line 153
    .line 154
    invoke-static {v0, v1, v11, v12}, Lcom/mxtech/subtitle/service/b;->x(JLjava/util/Map;Ljava/lang/String;)J

    .line 155
    .line 156
    .line 157
    move-result-wide v0

    .line 158
    long-to-int v1, v0

    .line 159
    if-nez v1, :cond_2

    .line 160
    .line 161
    const/4 v0, -0x1

    .line 162
    const/16 v19, -0x1

    .line 163
    .line 164
    goto :goto_3

    .line 165
    :cond_2
    move/from16 v19, v1

    .line 166
    .line 167
    :goto_3
    new-instance v0, LJ30;

    .line 168
    .line 169
    const-string v1, "MovieYear"

    .line 170
    .line 171
    invoke-static {v9, v10, v11, v1}, Lcom/mxtech/subtitle/service/b;->x(JLjava/util/Map;Ljava/lang/String;)J

    .line 172
    .line 173
    .line 174
    move-result-wide v12

    .line 175
    long-to-int v1, v12

    .line 176
    const-string v12, "SeriesSeason"

    .line 177
    .line 178
    invoke-static {v9, v10, v11, v12}, Lcom/mxtech/subtitle/service/b;->x(JLjava/util/Map;Ljava/lang/String;)J

    .line 179
    .line 180
    .line 181
    move-result-wide v11

    .line 182
    long-to-int v12, v11

    .line 183
    move-object v13, v0

    .line 184
    move/from16 v17, v1

    .line 185
    .line 186
    move/from16 v18, v12

    .line 187
    .line 188
    invoke-direct/range {v13 .. v19}, LJ30;-><init>(JLjava/lang/String;III)V

    .line 189
    .line 190
    .line 191
    invoke-virtual {v3, v0}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 192
    .line 193
    .line 194
    :cond_3
    const/4 v0, 0x1

    .line 195
    add-int/2addr v8, v0

    .line 196
    const/4 v0, 0x0

    .line 197
    const/4 v1, 0x1

    .line 198
    goto :goto_2

    .line 199
    :cond_4
    const/4 v0, 0x1

    .line 200
    const/4 v0, 0x0

    .line 201
    const/4 v1, 0x1

    .line 202
    goto/16 :goto_0

    .line 203
    .line 204
    :cond_5
    iget-object v0, v3, LPW;->e:Ljava/lang/String;

    .line 205
    .line 206
    invoke-virtual {v2, v0}, Lcom/mxtech/subtitle/service/b;->g(Ljava/lang/String;)Ljava/util/List;

    .line 207
    .line 208
    .line 209
    move-result-object v3

    .line 210
    :cond_6
    return-object v3
.end method

.method public final g(Ljava/lang/String;)Ljava/util/List;
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "LJ30;",
            ">;"
        }
    .end annotation

    .line 1
    const-string v0, "SearchMoviesOnIMDB"

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    new-array v2, v1, [Ljava/lang/Object;

    .line 5
    .line 6
    const/4 v3, 0x0

    .line 7
    aput-object p1, v2, v3

    .line 8
    .line 9
    invoke-static {v1, v0, v2}, Lcom/mxtech/subtitle/service/b;->r(ILjava/lang/String;[Ljava/lang/Object;)Ljava/util/Map;

    .line 10
    .line 11
    .line 12
    move-result-object p1

    .line 13
    new-instance v0, LrA0;

    .line 14
    .line 15
    invoke-direct {v0}, LrA0;-><init>()V

    .line 16
    .line 17
    .line 18
    const-string v2, "data"

    .line 19
    .line 20
    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object p1

    .line 24
    instance-of v2, p1, [Ljava/lang/Object;

    .line 25
    .line 26
    if-eqz v2, :cond_1

    .line 27
    .line 28
    check-cast p1, [Ljava/lang/Object;

    .line 29
    .line 30
    array-length v2, p1

    .line 31
    :goto_0
    if-ge v3, v2, :cond_1

    .line 32
    .line 33
    aget-object v4, p1, v3

    .line 34
    .line 35
    instance-of v5, v4, Ljava/util/Map;

    .line 36
    .line 37
    if-eqz v5, :cond_0

    .line 38
    .line 39
    check-cast v4, Ljava/util/Map;

    .line 40
    .line 41
    const-string v5, "id"

    .line 42
    .line 43
    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 44
    .line 45
    .line 46
    move-result-object v5

    .line 47
    const-string v6, "title"

    .line 48
    .line 49
    invoke-interface {v4, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 50
    .line 51
    .line 52
    move-result-object v4

    .line 53
    move-object v9, v4

    .line 54
    check-cast v9, Ljava/lang/String;

    .line 55
    .line 56
    if-eqz v5, :cond_0

    .line 57
    .line 58
    if-eqz v9, :cond_0

    .line 59
    .line 60
    invoke-static {v5}, Lcom/mxtech/subtitle/service/b;->y(Ljava/lang/Object;)J

    .line 61
    .line 62
    .line 63
    move-result-wide v7

    .line 64
    new-instance v4, LJ30;

    .line 65
    .line 66
    const/4 v11, 0x0

    .line 67
    const/4 v12, -0x1

    .line 68
    const/4 v10, 0x0

    .line 69
    move-object v6, v4

    .line 70
    invoke-direct/range {v6 .. v12}, LJ30;-><init>(JLjava/lang/String;III)V

    .line 71
    .line 72
    .line 73
    invoke-virtual {v0, v4}, LrA0;->add(Ljava/lang/Object;)Z

    .line 74
    .line 75
    .line 76
    :cond_0
    add-int/2addr v3, v1

    .line 77
    goto :goto_0

    .line 78
    :cond_1
    return-object v0
.end method

.method public final h(JLPW;LYt0;Ljava/util/Locale;)V
    .locals 7

    .line 1
    const/4 v0, 0x1

    .line 2
    const/4 v1, 0x0

    .line 3
    invoke-virtual {p0, p3}, Lcom/mxtech/subtitle/service/b;->A(LPW;)Lcom/mxtech/subtitle/service/b$d;

    .line 4
    .line 5
    .line 6
    move-result-object p3

    .line 7
    invoke-virtual {p0, p4}, Lcom/mxtech/subtitle/service/b;->B(LYt0;)Lcom/mxtech/subtitle/service/b$f;

    .line 8
    .line 9
    .line 10
    move-result-object p4

    .line 11
    iput-wide p1, p3, Lcom/mxtech/subtitle/service/b$d;->a:J

    .line 12
    .line 13
    new-instance v2, LP6;

    .line 14
    .line 15
    const/4 v3, 0x2

    .line 16
    invoke-direct {v2, v3}, Loq0;-><init>(I)V

    .line 17
    .line 18
    .line 19
    new-instance v4, Ljava/util/HashMap;

    .line 20
    .line 21
    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    .line 22
    .line 23
    .line 24
    const-string v5, "idmovieimdb"

    .line 25
    .line 26
    invoke-static {p1, p2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object p1

    .line 30
    invoke-virtual {v2, v5, p1}, Loq0;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    if-eqz p5, :cond_0

    .line 34
    .line 35
    invoke-static {p5}, Lcom/mxtech/subtitle/service/b;->z(Ljava/util/Locale;)Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object p1

    .line 39
    if-eqz p1, :cond_0

    .line 40
    .line 41
    const-string p2, "sublanguageid"

    .line 42
    .line 43
    invoke-virtual {v2, p2, p1}, Loq0;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 44
    .line 45
    .line 46
    :cond_0
    invoke-virtual {p3, v4}, Lcom/mxtech/subtitle/service/b$d;->a(Ljava/util/HashMap;)V

    .line 47
    .line 48
    .line 49
    invoke-virtual {p4, v4}, Lcom/mxtech/subtitle/service/b$f;->a(Ljava/util/HashMap;)V

    .line 50
    .line 51
    .line 52
    iget-object p1, p4, Lcom/mxtech/subtitle/service/b$f;->b:[B

    .line 53
    .line 54
    iget-object p2, p4, Lcom/mxtech/subtitle/service/b$f;->c:LYt0;

    .line 55
    .line 56
    :try_start_0
    new-instance p3, Ljava/io/ByteArrayOutputStream;

    .line 57
    .line 58
    invoke-virtual {p2}, LYt0;->e()I

    .line 59
    .line 60
    .line 61
    move-result p4

    .line 62
    mul-int/lit8 p4, p4, 0x2

    .line 63
    .line 64
    const/4 p5, 0x3

    .line 65
    div-int/2addr p4, p5

    .line 66
    invoke-direct {p3, p4}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 67
    .line 68
    .line 69
    new-instance p4, Landroid/util/Base64OutputStream;

    .line 70
    .line 71
    invoke-direct {p4, p3, p5}, Landroid/util/Base64OutputStream;-><init>(Ljava/io/OutputStream;I)V

    .line 72
    .line 73
    .line 74
    invoke-virtual {p2}, LYt0;->a()Ljava/io/InputStream;

    .line 75
    .line 76
    .line 77
    move-result-object p5
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 78
    const/4 v5, 0x0

    .line 79
    :goto_0
    :try_start_1
    invoke-virtual {p5, p1}, Ljava/io/InputStream;->read([B)I

    .line 80
    .line 81
    .line 82
    move-result v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 83
    if-gez v6, :cond_2

    .line 84
    .line 85
    if-eqz v5, :cond_1

    .line 86
    .line 87
    :try_start_2
    invoke-virtual {p5}, Ljava/io/InputStream;->close()V

    .line 88
    .line 89
    .line 90
    invoke-virtual {p4}, Landroid/util/Base64OutputStream;->close()V

    .line 91
    .line 92
    .line 93
    const-string p1, "subcontent"

    .line 94
    .line 95
    const-string p2, "ASCII"

    .line 96
    .line 97
    invoke-virtual {p3, p2}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    .line 98
    .line 99
    .line 100
    move-result-object p2

    .line 101
    invoke-virtual {v4, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 102
    .line 103
    .line 104
    new-instance p1, LP6;

    .line 105
    .line 106
    invoke-direct {p1, v3}, Loq0;-><init>(I)V

    .line 107
    .line 108
    .line 109
    const-string p2, "baseinfo"

    .line 110
    .line 111
    invoke-virtual {p1, p2, v2}, Loq0;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 112
    .line 113
    .line 114
    const-string p2, "cd1"

    .line 115
    .line 116
    invoke-virtual {p1, p2, v4}, Loq0;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 117
    .line 118
    .line 119
    new-array p2, v0, [Ljava/lang/Object;

    .line 120
    .line 121
    aput-object p1, p2, v1

    .line 122
    .line 123
    const-string p1, "UploadSubtitles"

    .line 124
    .line 125
    invoke-static {v0, p1, p2}, Lcom/mxtech/subtitle/service/b;->r(ILjava/lang/String;[Ljava/lang/Object;)Ljava/util/Map;

    .line 126
    .line 127
    .line 128
    return-void

    .line 129
    :catch_0
    move-exception p1

    .line 130
    goto :goto_2

    .line 131
    :cond_1
    :try_start_3
    new-instance p1, Lcom/mxtech/subtitle/service/SubtitleService$SubtitleFileReadException;

    .line 132
    .line 133
    new-instance p3, Ljava/lang/StringBuilder;

    .line 134
    .line 135
    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    .line 136
    .line 137
    .line 138
    const-string p4, "Can\'t read subtitle "

    .line 139
    .line 140
    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 141
    .line 142
    .line 143
    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 144
    .line 145
    .line 146
    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 147
    .line 148
    .line 149
    move-result-object p2

    .line 150
    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 151
    .line 152
    .line 153
    throw p1

    .line 154
    :catchall_0
    move-exception p1

    .line 155
    goto :goto_1

    .line 156
    :cond_2
    add-int/2addr v5, v6

    .line 157
    invoke-virtual {p4, p1, v1, v6}, Landroid/util/Base64OutputStream;->write([BII)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 158
    .line 159
    .line 160
    goto :goto_0

    .line 161
    :goto_1
    :try_start_4
    invoke-virtual {p5}, Ljava/io/InputStream;->close()V

    .line 162
    .line 163
    .line 164
    throw p1
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    .line 165
    :goto_2
    new-instance p2, Lcom/mxtech/subtitle/service/SubtitleService$SubtitleFileReadException;

    .line 166
    .line 167
    invoke-direct {p2, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    .line 168
    .line 169
    .line 170
    throw p2
.end method

.method public final p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 1
    const-string v0, "UserRegister"

    .line 2
    .line 3
    const/4 v1, 0x3

    .line 4
    new-array v1, v1, [Ljava/lang/Object;

    .line 5
    .line 6
    const/4 v2, 0x0

    .line 7
    aput-object p1, v1, v2

    .line 8
    .line 9
    const/4 p1, 0x1

    .line 10
    aput-object p3, v1, p1

    .line 11
    .line 12
    const/4 p1, 0x2

    .line 13
    aput-object p2, v1, p1

    .line 14
    .line 15
    invoke-static {p1, v0, v1}, Lcom/mxtech/subtitle/service/b;->r(ILjava/lang/String;[Ljava/lang/Object;)Ljava/util/Map;

    .line 16
    .line 17
    .line 18
    return-void
.end method
