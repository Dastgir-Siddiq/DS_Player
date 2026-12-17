.class public Lcom/mxtech/videoplayer/pro/App;
.super Lcom/mxtech/videoplayer/e;
.source "App.java"


# instance fields
.field public Q:LI21;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/mxtech/videoplayer/e;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static M()Z
    .locals 3
    .annotation build Landroid/annotation/TargetApi;
        value = 0x12
    .end annotation

    .line 1
    sget-object v0, LlV;->y:LlV;

    .line 2
    .line 3
    const-string v1, "user"

    .line 4
    .line 5
    invoke-static {v0, v1}, Lcom/mxtech/app/Apps;->h(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    check-cast v0, Landroid/os/UserManager;

    .line 10
    .line 11
    const/4 v1, 0x0

    .line 12
    if-nez v0, :cond_0

    .line 13
    .line 14
    return v1

    .line 15
    :cond_0
    sget-object v2, LlV;->y:LlV;

    .line 16
    .line 17
    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object v2

    .line 21
    invoke-virtual {v0, v2}, Landroid/os/UserManager;->getApplicationRestrictions(Ljava/lang/String;)Landroid/os/Bundle;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    if-nez v0, :cond_1

    .line 26
    .line 27
    return v1

    .line 28
    :cond_1
    const-string v2, "managed"

    .line 29
    .line 30
    invoke-virtual {v0, v2}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    .line 31
    .line 32
    .line 33
    move-result v0

    .line 34
    if-nez v0, :cond_2

    .line 35
    .line 36
    return v1

    .line 37
    :cond_2
    const/4 v0, 0x1

    .line 38
    return v0
.end method

.method public static O(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 4

    .line 1
    const/4 v0, 0x2

    .line 2
    new-instance v1, Ljava/util/ArrayList;

    .line 3
    .line 4
    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 5
    .line 6
    .line 7
    invoke-static {p0}, Lf6;->p(Landroid/content/Context;)LDK;

    .line 8
    .line 9
    .line 10
    move-result-object v2

    .line 11
    invoke-interface {v2, p1}, LDK;->b(Ljava/lang/String;)Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object p1

    .line 15
    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 16
    .line 17
    .line 18
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 19
    .line 20
    .line 21
    move-result-object p1

    .line 22
    const v2, 0x7f1200ea

    .line 23
    .line 24
    .line 25
    invoke-virtual {p1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object p1

    .line 29
    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 30
    .line 31
    .line 32
    new-instance p1, Ljava/lang/StringBuilder;

    .line 33
    .line 34
    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 35
    .line 36
    .line 37
    const-string p2, " {read_more}"

    .line 38
    .line 39
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 40
    .line 41
    .line 42
    if-eqz p3, :cond_0

    .line 43
    .line 44
    const-string p2, "\n\n"

    .line 45
    .line 46
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 47
    .line 48
    .line 49
    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 50
    .line 51
    .line 52
    :cond_0
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    .line 53
    .line 54
    .line 55
    move-result-object p2

    .line 56
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 57
    .line 58
    .line 59
    move-result-object p3

    .line 60
    invoke-virtual {p2}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    .line 61
    .line 62
    .line 63
    move-result-object v2

    .line 64
    invoke-virtual {p2}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    .line 65
    .line 66
    .line 67
    move-result-object p2

    .line 68
    new-array v0, v0, [Ljava/lang/Object;

    .line 69
    .line 70
    const/4 v3, 0x0

    .line 71
    aput-object v2, v0, v3

    .line 72
    .line 73
    const/4 v2, 0x1

    .line 74
    aput-object p2, v0, v2

    .line 75
    .line 76
    const p2, 0x7f1203ee

    .line 77
    .line 78
    .line 79
    invoke-virtual {p3, p2, v0}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    .line 80
    .line 81
    .line 82
    move-result-object p2

    .line 83
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 84
    .line 85
    .line 86
    move-result p3

    .line 87
    new-array p3, p3, [Ljava/lang/String;

    .line 88
    .line 89
    invoke-virtual {v1, p3}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 90
    .line 91
    .line 92
    move-result-object p3

    .line 93
    check-cast p3, [Ljava/lang/String;

    .line 94
    .line 95
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 96
    .line 97
    .line 98
    move-result-object v0

    .line 99
    const v1, 0x7f1200fe

    .line 100
    .line 101
    .line 102
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 103
    .line 104
    .line 105
    move-result-object v0

    .line 106
    sget v1, Lcom/mxtech/videoplayer/pro/ActivityMessenger;->h0:I

    .line 107
    .line 108
    new-instance v1, Landroid/content/Intent;

    .line 109
    .line 110
    const-class v2, Lcom/mxtech/videoplayer/pro/ActivityMessenger;

    .line 111
    .line 112
    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 113
    .line 114
    .line 115
    const-string v2, "message"

    .line 116
    .line 117
    invoke-virtual {v1, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/CharSequence;)Landroid/content/Intent;

    .line 118
    .line 119
    .line 120
    const-string p1, "type"

    .line 121
    .line 122
    invoke-virtual {v1, p1, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 123
    .line 124
    .line 125
    if-eqz p2, :cond_1

    .line 126
    .line 127
    const-string p1, "readmore_url"

    .line 128
    .line 129
    invoke-virtual {v1, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 130
    .line 131
    .line 132
    :cond_1
    const-string p1, "package_uris"

    .line 133
    .line 134
    invoke-virtual {v1, p1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 135
    .line 136
    .line 137
    const-string p1, "fail_message"

    .line 138
    .line 139
    invoke-virtual {v1, p1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 140
    .line 141
    .line 142
    :try_start_0
    invoke-virtual {p0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 143
    .line 144
    .line 145
    goto :goto_0

    .line 146
    :catch_0
    move-exception p1

    .line 147
    const-string p2, "MX.AppCompatActivity"

    .line 148
    .line 149
    const-string p3, ""

    .line 150
    .line 151
    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 152
    .line 153
    .line 154
    :goto_0
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 155
    .line 156
    .line 157
    return-void
.end method


# virtual methods
.method public final A()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 1
    const-class v0, Lcom/mxtech/videoplayer/pro/ActivityScreen;

    .line 2
    .line 3
    return-object v0
.end method

.method public final B()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 1
    const-class v0, Lcom/mxtech/videoplayer/pro/ActivityMediaList;

    .line 2
    .line 3
    return-object v0
.end method

.method public final C()LP60;
    .locals 2

    .line 1
    new-instance v0, LP60;

    .line 2
    .line 3
    const/4 v1, 0x4

    .line 4
    invoke-direct {v0, v1}, LP60;-><init>(I)V

    .line 5
    .line 6
    .line 7
    new-instance v1, LNf0;

    .line 8
    .line 9
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 10
    .line 11
    .line 12
    iput-object v1, v0, LP60;->e:Ljava/lang/Object;

    .line 13
    .line 14
    return-object v0
.end method

.method public final G()V
    .locals 4

    .line 1
    invoke-super {p0}, Lcom/mxtech/videoplayer/e;->G()V

    .line 2
    .line 3
    .line 4
    sget-boolean v0, Lq1;->a:Z

    .line 5
    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    invoke-static {}, LTq0;->b()LTq0;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    const-string v1, "com.mxtech.videoplayer.transfer.bundle.R2"

    .line 13
    .line 14
    invoke-virtual {v0, v1}, LTq0;->o(Ljava/lang/String;)V

    .line 15
    .line 16
    .line 17
    :cond_0
    sget-boolean v0, LRd;->P:Z

    .line 18
    .line 19
    if-eqz v0, :cond_1

    .line 20
    .line 21
    invoke-static {}, LTq0;->b()LTq0;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    const-string v1, "com.mxtech.torrent.R2"

    .line 26
    .line 27
    invoke-virtual {v0, v1}, LTq0;->o(Ljava/lang/String;)V

    .line 28
    .line 29
    .line 30
    :cond_1
    invoke-static {}, LAN;->o()Z

    .line 31
    .line 32
    .line 33
    move-result v0

    .line 34
    if-eqz v0, :cond_2

    .line 35
    .line 36
    sget-object v0, Ltf0;->a:Lqm;

    .line 37
    .line 38
    new-instance v1, Lsf0;

    .line 39
    .line 40
    const/4 v2, 0x0

    .line 41
    invoke-direct {v1, p0, v2}, Lsf0;-><init>(Lcom/mxtech/videoplayer/pro/App;Ltm;)V

    .line 42
    .line 43
    .line 44
    const/4 v3, 0x3

    .line 45
    invoke-static {v0, v2, v1, v3}, LsN;->l(Lkn;Ldn;LUD;I)LZr0;

    .line 46
    .line 47
    .line 48
    :cond_2
    return-void
.end method

.method public final H()LTq0$b;
    .locals 4

    .line 1
    invoke-super {p0}, Lcom/mxtech/videoplayer/e;->H()LTq0$b;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const/4 v1, 0x1

    .line 6
    iput-boolean v1, v0, LTq0$b;->d:Z

    .line 7
    .line 8
    iget-object v1, v0, LTq0$b;->c:Ljava/util/HashMap;

    .line 9
    .line 10
    const-string v2, "external_skin_battery_saving.mxskin"

    .line 11
    .line 12
    const-class v3, Ldw0;

    .line 13
    .line 14
    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 15
    .line 16
    .line 17
    return-object v0
.end method

.method public final I()Z
    .locals 3

    .line 1
    sget-object v0, LlV;->A:LM90;

    .line 2
    .line 3
    iget-object v0, v0, LM90;->d:Landroid/content/SharedPreferences;

    .line 4
    .line 5
    const-string v1, "direct_manage"

    .line 6
    .line 7
    const/4 v2, 0x0

    .line 8
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    return v0
.end method

.method public final J()Ljava/lang/Boolean;
    .locals 1

    .line 1
    invoke-static {}, LgR;->b()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    return-object v0
.end method

.method public final K()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "+",
            "LnL;",
            ">;"
        }
    .end annotation

    .line 1
    const-class v0, Liw0;

    .line 2
    .line 3
    return-object v0
.end method

.method public final N()Z
    .locals 7

    .line 1
    const-string v0, "android.permission.GET_ACCOUNTS"

    .line 2
    .line 3
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 4
    .line 5
    const/16 v2, 0x17

    .line 6
    .line 7
    const/4 v3, 0x0

    .line 8
    if-lt v1, v2, :cond_9

    .line 9
    .line 10
    invoke-static {}, LgR;->b()Z

    .line 11
    .line 12
    .line 13
    move-result v1

    .line 14
    if-nez v1, :cond_9

    .line 15
    .line 16
    sget-object v1, LfR;->a:LfR$a;

    .line 17
    .line 18
    if-eqz v1, :cond_0

    .line 19
    .line 20
    goto/16 :goto_6

    .line 21
    .line 22
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 23
    .line 24
    .line 25
    move-result-object v1

    .line 26
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object v2

    .line 30
    const/16 v4, 0x1000

    .line 31
    .line 32
    invoke-virtual {v1, v2, v4}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    .line 33
    .line 34
    .line 35
    move-result-object v1

    .line 36
    iget-object v1, v1, Landroid/content/pm/PackageInfo;->requestedPermissions:[Ljava/lang/String;

    .line 37
    .line 38
    if-eqz v1, :cond_9

    .line 39
    .line 40
    array-length v2, v1

    .line 41
    const/4 v4, 0x0

    .line 42
    :goto_0
    if-ge v4, v2, :cond_9

    .line 43
    .line 44
    aget-object v5, v1, v4

    .line 45
    .line 46
    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 47
    .line 48
    .line 49
    move-result v5

    .line 50
    if-eqz v5, :cond_8

    .line 51
    .line 52
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_1

    .line 53
    .line 54
    const/16 v1, 0x1a

    .line 55
    .line 56
    const/4 v2, 0x1

    .line 57
    if-lt v0, v1, :cond_6

    .line 58
    .line 59
    :try_start_1
    sget-object v0, LlV;->y:LlV;

    .line 60
    .line 61
    invoke-static {v0}, Landroid/accounts/AccountManager;->get(Landroid/content/Context;)Landroid/accounts/AccountManager;

    .line 62
    .line 63
    .line 64
    move-result-object v0

    .line 65
    invoke-virtual {v0}, Landroid/accounts/AccountManager;->getAccounts()[Landroid/accounts/Account;

    .line 66
    .line 67
    .line 68
    move-result-object v0

    .line 69
    if-eqz v0, :cond_4

    .line 70
    .line 71
    array-length v1, v0

    .line 72
    if-gtz v1, :cond_1

    .line 73
    .line 74
    goto :goto_3

    .line 75
    :cond_1
    array-length v1, v0

    .line 76
    const/4 v4, 0x0

    .line 77
    :goto_1
    if-ge v4, v1, :cond_4

    .line 78
    .line 79
    aget-object v5, v0, v4

    .line 80
    .line 81
    iget-object v5, v5, Landroid/accounts/Account;->name:Ljava/lang/String;

    .line 82
    .line 83
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 84
    .line 85
    .line 86
    move-result v6

    .line 87
    if-eqz v6, :cond_2

    .line 88
    .line 89
    const/4 v5, 0x0

    .line 90
    goto :goto_2

    .line 91
    :cond_2
    sget-object v6, Landroid/util/Patterns;->EMAIL_ADDRESS:Ljava/util/regex/Pattern;

    .line 92
    .line 93
    invoke-virtual {v6, v5}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    .line 94
    .line 95
    .line 96
    move-result-object v5

    .line 97
    invoke-virtual {v5}, Ljava/util/regex/Matcher;->matches()Z

    .line 98
    .line 99
    .line 100
    move-result v5
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 101
    :goto_2
    if-eqz v5, :cond_3

    .line 102
    .line 103
    const/4 v0, 0x1

    .line 104
    goto :goto_4

    .line 105
    :cond_3
    add-int/lit8 v4, v4, 0x1

    .line 106
    .line 107
    goto :goto_1

    .line 108
    :cond_4
    :goto_3
    const/4 v0, 0x0

    .line 109
    :goto_4
    if-eqz v0, :cond_5

    .line 110
    .line 111
    return v3

    .line 112
    :catch_0
    :cond_5
    return v2

    .line 113
    :cond_6
    :try_start_2
    invoke-static {p0}, LN0;->b(Lcom/mxtech/videoplayer/pro/App;)I

    .line 114
    .line 115
    .line 116
    move-result v0
    :try_end_2
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_2 .. :try_end_2} :catch_1

    .line 117
    const/4 v1, -0x1

    .line 118
    if-ne v0, v1, :cond_7

    .line 119
    .line 120
    const/4 v3, 0x1

    .line 121
    :cond_7
    return v3

    .line 122
    :catch_1
    move-exception v0

    .line 123
    goto :goto_5

    .line 124
    :cond_8
    add-int/lit8 v4, v4, 0x1

    .line 125
    .line 126
    goto :goto_0

    .line 127
    :goto_5
    const-string v1, "MX"

    .line 128
    .line 129
    const-string v2, ""

    .line 130
    .line 131
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 132
    .line 133
    .line 134
    :cond_9
    :goto_6
    return v3
.end method

.method public final attachBaseContext(Landroid/content/Context;)V
    .locals 4

    .line 1
    invoke-super {p0, p1}, Lcom/mxtech/videoplayer/e;->attachBaseContext(Landroid/content/Context;)V

    .line 2
    .line 3
    .line 4
    new-instance p1, Lm50;

    .line 5
    .line 6
    invoke-direct {p1}, Lm50;-><init>()V

    .line 7
    .line 8
    .line 9
    sput-object p1, Lm50;->k:Lm50;

    .line 10
    .line 11
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object p1

    .line 15
    sput-object p1, Lm50;->n:Ljava/lang/String;

    .line 16
    .line 17
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 18
    .line 19
    .line 20
    move-result-object p1

    .line 21
    sget-object v0, Lm50;->n:Ljava/lang/String;

    .line 22
    .line 23
    const/4 v1, 0x0

    .line 24
    invoke-virtual {p1, v0, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    .line 25
    .line 26
    .line 27
    move-result-object p1

    .line 28
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 29
    .line 30
    const/16 v2, 0x1c

    .line 31
    .line 32
    if-lt v0, v2, :cond_0

    .line 33
    .line 34
    invoke-static {p1}, LMd0;->a(Landroid/content/pm/PackageInfo;)J

    .line 35
    .line 36
    .line 37
    move-result-wide v2

    .line 38
    goto :goto_0

    .line 39
    :cond_0
    iget v0, p1, Landroid/content/pm/PackageInfo;->versionCode:I

    .line 40
    .line 41
    int-to-long v2, v0

    .line 42
    :goto_0
    sput-wide v2, Lm50;->p:J

    .line 43
    .line 44
    iget-object p1, p1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    .line 45
    .line 46
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    .line 47
    .line 48
    .line 49
    move-result-object p1

    .line 50
    iget p1, p1, Landroid/content/pm/ApplicationInfo;->flags:I

    .line 51
    .line 52
    and-int/lit8 p1, p1, 0x2

    .line 53
    .line 54
    const/4 v0, 0x1

    .line 55
    if-eqz p1, :cond_1

    .line 56
    .line 57
    sput-boolean v0, Lm50;->q:Z

    .line 58
    .line 59
    :cond_1
    const-string p1, "com.mxtech.videoplayer.mxtransfer.ui.ActionActivity"

    .line 60
    .line 61
    :try_start_0
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 62
    .line 63
    .line 64
    const/4 p1, 0x1

    .line 65
    goto :goto_1

    .line 66
    :catch_0
    const/4 p1, 0x0

    .line 67
    :goto_1
    sput-boolean p1, Lq1;->a:Z

    .line 68
    .line 69
    const-string p1, "com.mxtech.torrent.TorrentModule"

    .line 70
    .line 71
    :try_start_1
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 72
    .line 73
    .line 74
    const/4 v1, 0x1

    .line 75
    :catch_1
    sput-boolean v1, LRd;->P:Z

    .line 76
    .line 77
    return-void
.end method

.method public final b()LI21;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/mxtech/videoplayer/pro/App;->Q:LI21;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    new-instance v0, LI21;

    .line 6
    .line 7
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    iput-object v0, p0, Lcom/mxtech/videoplayer/pro/App;->Q:LI21;

    .line 11
    .line 12
    :cond_0
    iget-object v0, p0, Lcom/mxtech/videoplayer/pro/App;->Q:LI21;

    .line 13
    .line 14
    return-object v0
.end method

.method public final c()I
    .locals 2

    .line 1
    invoke-static {}, LTq0;->b()LTq0;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const-string v1, "external_skin_battery_saving.mxskin"

    .line 6
    .line 7
    iget-object v0, v0, LTq0;->e:Ljava/lang/String;

    .line 8
    .line 9
    invoke-static {v1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    if-eqz v0, :cond_0

    .line 14
    .line 15
    const v0, 0x7f13012e

    .line 16
    .line 17
    .line 18
    return v0

    .line 19
    :cond_0
    invoke-static {}, LV90;->L()I

    .line 20
    .line 21
    .line 22
    move-result v0

    .line 23
    return v0
.end method

.method public final d()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "+",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation

    .line 1
    const-class v0, Lcom/mxtech/videoplayer/pro/theme/ProThemeListActivity;

    .line 2
    .line 3
    return-object v0
.end method

.method public final f()V
    .locals 1

    .line 1
    invoke-static {p0}, Lcom/ddx/axx/axx/axx/BH;->d(Lcom/mxtech/videoplayer/pro/App;)V

    .line 2
    .line 3
    .line 4
    const-string v0, "https://androidapi.mxplay.com"

    .line 5
    .line 6
    filled-new-array {v0}, [Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    invoke-static {v0}, Lcom/ddx/axx/axx/axx/BH;->w([Ljava/lang/String;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public final g()V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    invoke-static {p0, v0}, Lcom/ddx/axx/axx/axx/BH;->b(LlV;I)V

    .line 3
    .line 4
    .line 5
    const-string v0, "https://androidapi.mxplay.com"

    .line 6
    .line 7
    filled-new-array {v0}, [Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    invoke-static {v0}, Lcom/ddx/axx/axx/axx/BH;->w([Ljava/lang/String;)V

    .line 12
    .line 13
    .line 14
    return-void
.end method

.method public final h(LlV;)V
    .locals 12

    .line 1
    const/4 v0, 0x1

    .line 2
    const/4 v1, 0x0

    .line 3
    invoke-super {p0, p1}, Lcom/mxtech/videoplayer/e;->h(LlV;)V

    .line 4
    .line 5
    .line 6
    new-instance v2, LHz;

    .line 7
    .line 8
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 9
    .line 10
    .line 11
    iput-object p1, v2, LHz;->k:Landroid/app/Application;

    .line 12
    .line 13
    new-instance v3, LGz;

    .line 14
    .line 15
    invoke-direct {v3, v2}, LGz;-><init>(LHz;)V

    .line 16
    .line 17
    .line 18
    invoke-static {}, LqV;->d()Ljava/util/concurrent/ExecutorService;

    .line 19
    .line 20
    .line 21
    move-result-object v4

    .line 22
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 23
    .line 24
    .line 25
    move-result-object v5

    .line 26
    new-array v6, v0, [Ljava/lang/Integer;

    .line 27
    .line 28
    aput-object v5, v6, v1

    .line 29
    .line 30
    invoke-virtual {v3, v4, v6}, Landroid/os/AsyncTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 31
    .line 32
    .line 33
    invoke-virtual {p1, v2}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 34
    .line 35
    .line 36
    sput-object v2, LHz;->x:LHz;

    .line 37
    .line 38
    iget-object v3, v2, LHz;->d:Lcom/mxtech/bean/Configuration;

    .line 39
    .line 40
    if-eqz v3, :cond_0

    .line 41
    .line 42
    goto :goto_0

    .line 43
    :cond_0
    iget-object v3, v2, LHz;->e:Lcom/mxtech/bean/Configuration;

    .line 44
    .line 45
    :goto_0
    const-string v2, "https://evt.mxplay.com/v1/client/android/records"

    .line 46
    .line 47
    const-string v4, "MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEA3pFr7XaCkeeWOvxSE2LD/ezsmrXipKib3sMnF4IZVmN6yPGZ6ZgDMaZ9p8dAE0czwFCfiukMvwW7UlglcrTdQRWA8H1uF0A6IjoWAd7QteISx5J+tjQDnlFW95eK/Mov0lYhZfODK0+sPF/bBVLUvoE/MoRDSw6uejeC4RtQZqppFRSkwkrCgX+afF9D+HWJaI6dGscJYA13QGtaBgC5JcWJg5GXpK3bG8Y1rw0wLCXicNxpdjFbqxp+C5UiHh59E5zkeeJwBYkFeQlPpr67VCX805NMDYyBg5iYAcR4gDFRszb+CURmryG668fc6X3bzVfg53hpOXsWx/NKtJ7rewIDAQAB"

    .line 48
    .line 49
    sget-object v5, Lay0;->a:Ljava/lang/String;

    .line 50
    .line 51
    new-instance v5, Lfy0$d;

    .line 52
    .line 53
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 54
    .line 55
    .line 56
    new-instance v6, Ljava/util/ArrayList;

    .line 57
    .line 58
    const/4 v7, 0x4

    .line 59
    invoke-direct {v6, v7}, Ljava/util/ArrayList;-><init>(I)V

    .line 60
    .line 61
    .line 62
    iput-object v6, v5, Lfy0$d;->a:Ljava/util/ArrayList;

    .line 63
    .line 64
    new-instance v6, Ljava/util/HashMap;

    .line 65
    .line 66
    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    .line 67
    .line 68
    .line 69
    if-eqz v3, :cond_4

    .line 70
    .line 71
    invoke-virtual {v3}, Lcom/mxtech/bean/Configuration;->getFeatures()Lcom/mxtech/bean/Configuration$Features;

    .line 72
    .line 73
    .line 74
    move-result-object v7

    .line 75
    if-eqz v7, :cond_4

    .line 76
    .line 77
    invoke-virtual {v3}, Lcom/mxtech/bean/Configuration;->getFeatures()Lcom/mxtech/bean/Configuration$Features;

    .line 78
    .line 79
    .line 80
    move-result-object v7

    .line 81
    iget-object v7, v7, Lcom/mxtech/bean/Configuration$Features;->trackingFilters:Ljava/util/List;

    .line 82
    .line 83
    if-eqz v7, :cond_4

    .line 84
    .line 85
    invoke-virtual {v3}, Lcom/mxtech/bean/Configuration;->getFeatures()Lcom/mxtech/bean/Configuration$Features;

    .line 86
    .line 87
    .line 88
    move-result-object v3

    .line 89
    iget-object v3, v3, Lcom/mxtech/bean/Configuration$Features;->trackingFilters:Ljava/util/List;

    .line 90
    .line 91
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 92
    .line 93
    .line 94
    move-result-object v3

    .line 95
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 96
    .line 97
    .line 98
    move-result v7

    .line 99
    if-eqz v7, :cond_1

    .line 100
    .line 101
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 102
    .line 103
    .line 104
    move-result-object v7

    .line 105
    check-cast v7, Lcom/mxtech/bean/Configuration$TrackingFilter;

    .line 106
    .line 107
    iget-object v8, v7, Lcom/mxtech/bean/Configuration$TrackingFilter;->name:Ljava/lang/String;

    .line 108
    .line 109
    invoke-virtual {v6, v8, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 110
    .line 111
    .line 112
    goto :goto_1

    .line 113
    :cond_1
    const-string v3, "mx"

    .line 114
    .line 115
    invoke-virtual {v6, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 116
    .line 117
    .line 118
    move-result-object v3

    .line 119
    check-cast v3, Lcom/mxtech/bean/Configuration$TrackingFilter;

    .line 120
    .line 121
    if-eqz v3, :cond_2

    .line 122
    .line 123
    iget-boolean v3, v3, Lcom/mxtech/bean/Configuration$TrackingFilter;->enabled:Z

    .line 124
    .line 125
    goto :goto_2

    .line 126
    :cond_2
    const/4 v3, 0x1

    .line 127
    :goto_2
    const-string v7, "flurry"

    .line 128
    .line 129
    invoke-virtual {v6, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 130
    .line 131
    .line 132
    move-result-object v7

    .line 133
    check-cast v7, Lcom/mxtech/bean/Configuration$TrackingFilter;

    .line 134
    .line 135
    const-string v7, "firebase"

    .line 136
    .line 137
    invoke-virtual {v6, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 138
    .line 139
    .line 140
    move-result-object v7

    .line 141
    check-cast v7, Lcom/mxtech/bean/Configuration$TrackingFilter;

    .line 142
    .line 143
    if-eqz v7, :cond_3

    .line 144
    .line 145
    iget-boolean v7, v7, Lcom/mxtech/bean/Configuration$TrackingFilter;->enabled:Z

    .line 146
    .line 147
    goto :goto_4

    .line 148
    :cond_3
    :goto_3
    const/4 v7, 0x1

    .line 149
    goto :goto_4

    .line 150
    :cond_4
    const/4 v3, 0x1

    .line 151
    goto :goto_3

    .line 152
    :goto_4
    if-eqz v3, :cond_e

    .line 153
    .line 154
    new-instance v3, Lay0$d;

    .line 155
    .line 156
    const/4 v8, 0x0

    .line 157
    invoke-direct {v3, v8}, Lay0$d;-><init>(Lra0;)V

    .line 158
    .line 159
    .line 160
    new-instance v9, Lay0$c;

    .line 161
    .line 162
    new-instance v10, Lay0$j;

    .line 163
    .line 164
    const-string v11, "mx"

    .line 165
    .line 166
    invoke-virtual {v6, v11}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 167
    .line 168
    .line 169
    move-result-object v11

    .line 170
    check-cast v11, Lcom/mxtech/bean/Configuration$TrackingFilter;

    .line 171
    .line 172
    invoke-direct {v10, v11}, Lay0$j;-><init>(Lcom/mxtech/bean/Configuration$TrackingFilter;)V

    .line 173
    .line 174
    .line 175
    invoke-direct {v9, v10}, Lay0$c;-><init>(Lay0$j;)V

    .line 176
    .line 177
    .line 178
    new-instance v10, Lr50$a;

    .line 179
    .line 180
    invoke-direct {v10}, LOb$a;-><init>()V

    .line 181
    .line 182
    .line 183
    iput-object p1, v10, Lr50$a;->c:LlV;

    .line 184
    .line 185
    const/16 v11, 0xfa0

    .line 186
    .line 187
    iput v11, v10, Lr50$a;->e:I

    .line 188
    .line 189
    iput-object v2, v10, Lr50$a;->i:Ljava/lang/String;

    .line 190
    .line 191
    invoke-static {}, LqV;->d()Ljava/util/concurrent/ExecutorService;

    .line 192
    .line 193
    .line 194
    move-result-object v2

    .line 195
    iput-object v2, v10, Lr50$a;->j:Ljava/util/concurrent/Executor;

    .line 196
    .line 197
    const/16 v2, 0x64

    .line 198
    .line 199
    iput v2, v10, Lr50$a;->d:I

    .line 200
    .line 201
    const/16 v2, 0x3c00

    .line 202
    .line 203
    iput v2, v10, Lr50$a;->k:I

    .line 204
    .line 205
    const v2, 0xc800

    .line 206
    .line 207
    .line 208
    iput v2, v10, Lr50$a;->l:I

    .line 209
    .line 210
    iput-boolean v0, v10, Lr50$a;->m:Z

    .line 211
    .line 212
    iput-boolean v0, v10, Lr50$a;->o:Z

    .line 213
    .line 214
    iput-object v4, v10, Lr50$a;->n:Ljava/lang/String;

    .line 215
    .line 216
    iput-boolean v0, v10, Lr50$a;->p:Z

    .line 217
    .line 218
    new-instance v2, Lat0;

    .line 219
    .line 220
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 221
    .line 222
    .line 223
    iput-object v2, v10, Lr50$a;->h:LPa0;

    .line 224
    .line 225
    sget-object v2, Lay0;->f:Lay0$i;

    .line 226
    .line 227
    iput-object v2, v10, Lr50$a;->g:Lsa0;

    .line 228
    .line 229
    iput-object v3, v10, Lr50$a;->f:Lra0;

    .line 230
    .line 231
    iput-object v9, v10, LOb$a;->a:Lax;

    .line 232
    .line 233
    invoke-virtual {v5, v10}, Lfy0$d;->a(LOb$a;)V

    .line 234
    .line 235
    .line 236
    new-instance v2, Lqp;

    .line 237
    .line 238
    const/16 v3, 0x12

    .line 239
    .line 240
    invoke-direct {v2, v3}, Lqp;-><init>(I)V

    .line 241
    .line 242
    .line 243
    iput-object v2, v5, Lfy0$d;->b:Lqp;

    .line 244
    .line 245
    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 246
    .line 247
    .line 248
    move-result v2

    .line 249
    if-nez v2, :cond_5

    .line 250
    .line 251
    new-instance v2, Ln50$a;

    .line 252
    .line 253
    invoke-direct {v2}, Ln50$a;-><init>()V

    .line 254
    .line 255
    .line 256
    iput-object p1, v2, Ln50$a;->c:LlV;

    .line 257
    .line 258
    invoke-static {}, LqV;->d()Ljava/util/concurrent/ExecutorService;

    .line 259
    .line 260
    .line 261
    move-result-object v3

    .line 262
    iput-object v3, v2, Ln50$a;->g:Ljava/util/concurrent/Executor;

    .line 263
    .line 264
    iput-boolean v0, v2, Ln50$a;->h:Z

    .line 265
    .line 266
    const-string v3, "search"

    .line 267
    .line 268
    iput-object v3, v2, Ln50$a;->i:Ljava/lang/String;

    .line 269
    .line 270
    iput-boolean v1, v2, Ln50$a;->j:Z

    .line 271
    .line 272
    invoke-virtual {v5, v2}, Lfy0$d;->a(LOb$a;)V

    .line 273
    .line 274
    .line 275
    :cond_5
    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 276
    .line 277
    .line 278
    move-result v2

    .line 279
    if-nez v2, :cond_6

    .line 280
    .line 281
    new-instance v2, Ln50$a;

    .line 282
    .line 283
    invoke-direct {v2}, Ln50$a;-><init>()V

    .line 284
    .line 285
    .line 286
    iput-object p1, v2, Ln50$a;->c:LlV;

    .line 287
    .line 288
    invoke-static {}, LqV;->d()Ljava/util/concurrent/ExecutorService;

    .line 289
    .line 290
    .line 291
    move-result-object v3

    .line 292
    iput-object v3, v2, Ln50$a;->g:Ljava/util/concurrent/Executor;

    .line 293
    .line 294
    iput-boolean v0, v2, Ln50$a;->h:Z

    .line 295
    .line 296
    const-string v3, "gaana"

    .line 297
    .line 298
    iput-object v3, v2, Ln50$a;->i:Ljava/lang/String;

    .line 299
    .line 300
    new-instance v3, Lay0$g;

    .line 301
    .line 302
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 303
    .line 304
    .line 305
    iput-object v3, v2, Ln50$a;->d:Lra0;

    .line 306
    .line 307
    iput-boolean v1, v2, Ln50$a;->j:Z

    .line 308
    .line 309
    invoke-virtual {v5, v2}, Lfy0$d;->a(LOb$a;)V

    .line 310
    .line 311
    .line 312
    :cond_6
    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 313
    .line 314
    .line 315
    move-result v2

    .line 316
    if-nez v2, :cond_7

    .line 317
    .line 318
    new-instance v2, Ln50$a;

    .line 319
    .line 320
    invoke-direct {v2}, Ln50$a;-><init>()V

    .line 321
    .line 322
    .line 323
    iput-object p1, v2, Ln50$a;->c:LlV;

    .line 324
    .line 325
    invoke-static {}, LqV;->d()Ljava/util/concurrent/ExecutorService;

    .line 326
    .line 327
    .line 328
    move-result-object v3

    .line 329
    iput-object v3, v2, Ln50$a;->g:Ljava/util/concurrent/Executor;

    .line 330
    .line 331
    iput-boolean v0, v2, Ln50$a;->h:Z

    .line 332
    .line 333
    const-string v3, "falcon"

    .line 334
    .line 335
    iput-object v3, v2, Ln50$a;->i:Ljava/lang/String;

    .line 336
    .line 337
    new-instance v3, Lay0$f;

    .line 338
    .line 339
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 340
    .line 341
    .line 342
    iput-object v3, v2, Ln50$a;->d:Lra0;

    .line 343
    .line 344
    iput-boolean v1, v2, Ln50$a;->j:Z

    .line 345
    .line 346
    invoke-virtual {v5, v2}, Lfy0$d;->a(LOb$a;)V

    .line 347
    .line 348
    .line 349
    :cond_7
    if-eqz v7, :cond_8

    .line 350
    .line 351
    new-instance v2, LqB$a;

    .line 352
    .line 353
    invoke-direct {v2}, LOb$a;-><init>()V

    .line 354
    .line 355
    .line 356
    iput-object p1, v2, LqB$a;->c:Landroid/app/Application;

    .line 357
    .line 358
    new-instance v3, Lay0$d;

    .line 359
    .line 360
    new-instance v4, LZx0;

    .line 361
    .line 362
    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    .line 363
    .line 364
    .line 365
    invoke-direct {v3, v4}, Lay0$d;-><init>(Lra0;)V

    .line 366
    .line 367
    .line 368
    iput-object v3, v2, LqB$a;->d:Lra0;

    .line 369
    .line 370
    new-instance v3, Lay0$k;

    .line 371
    .line 372
    new-instance v4, Lay0$j;

    .line 373
    .line 374
    const-string v7, "firebase"

    .line 375
    .line 376
    invoke-virtual {v6, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 377
    .line 378
    .line 379
    move-result-object v7

    .line 380
    check-cast v7, Lcom/mxtech/bean/Configuration$TrackingFilter;

    .line 381
    .line 382
    invoke-direct {v4, v7}, Lay0$j;-><init>(Lcom/mxtech/bean/Configuration$TrackingFilter;)V

    .line 383
    .line 384
    .line 385
    invoke-direct {v3, v4}, Lay0$k;-><init>(Lay0$j;)V

    .line 386
    .line 387
    .line 388
    iput-object v3, v2, LOb$a;->a:Lax;

    .line 389
    .line 390
    iput-boolean v0, v2, LOb$a;->b:Z

    .line 391
    .line 392
    invoke-virtual {v5, v2}, Lfy0$d;->a(LOb$a;)V

    .line 393
    .line 394
    .line 395
    :cond_8
    sget-object v2, Lm50;->k:Lm50;

    .line 396
    .line 397
    const-class v3, Ldy0;

    .line 398
    .line 399
    invoke-virtual {v2, v3}, Lm50;->a(Ljava/lang/Class;)Ljava/lang/Object;

    .line 400
    .line 401
    .line 402
    move-result-object v2

    .line 403
    check-cast v2, Ldy0;

    .line 404
    .line 405
    if-eqz v2, :cond_9

    .line 406
    .line 407
    const-string v3, "facebook"

    .line 408
    .line 409
    invoke-virtual {v6, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 410
    .line 411
    .line 412
    move-result-object v3

    .line 413
    check-cast v3, Lcom/mxtech/bean/Configuration$TrackingFilter;

    .line 414
    .line 415
    invoke-interface {v2}, Ldy0;->a()LOb$a;

    .line 416
    .line 417
    .line 418
    move-result-object v2

    .line 419
    if-eqz v2, :cond_9

    .line 420
    .line 421
    invoke-virtual {v5, v2}, Lfy0$d;->a(LOb$a;)V

    .line 422
    .line 423
    .line 424
    :cond_9
    sget-object v2, Lfy0;->c:Lfy0;

    .line 425
    .line 426
    const-class v2, Lfy0;

    .line 427
    .line 428
    monitor-enter v2

    .line 429
    :try_start_0
    new-instance v3, Lfy0;

    .line 430
    .line 431
    invoke-direct {v3, v5}, Lfy0;-><init>(Lfy0$d;)V

    .line 432
    .line 433
    .line 434
    sput-object v3, Lfy0;->c:Lfy0;

    .line 435
    .line 436
    sget-object v3, Lfy0;->c:Lfy0;

    .line 437
    .line 438
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 439
    .line 440
    .line 441
    sget-object v4, Lfy0;->d:Lfy0$e;

    .line 442
    .line 443
    new-instance v5, Lgy0;

    .line 444
    .line 445
    invoke-direct {v5, v1, v3}, Lgy0;-><init>(ILjava/lang/Object;)V

    .line 446
    .line 447
    .line 448
    invoke-virtual {v4, v5}, Lfy0$e;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 449
    .line 450
    .line 451
    monitor-exit v2

    .line 452
    const-string v2, ""

    .line 453
    .line 454
    const-string v3, "event"

    .line 455
    .line 456
    invoke-virtual {p1, v3, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    .line 457
    .line 458
    .line 459
    move-result-object v3

    .line 460
    const-string v4, "done"

    .line 461
    .line 462
    invoke-interface {v3, v4, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 463
    .line 464
    .line 465
    move-result v1

    .line 466
    if-eqz v1, :cond_a

    .line 467
    .line 468
    goto/16 :goto_6

    .line 469
    .line 470
    :cond_a
    new-instance v1, Ljava/util/HashMap;

    .line 471
    .line 472
    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 473
    .line 474
    .line 475
    :try_start_1
    const-string v5, "model"

    .line 476
    .line 477
    sget-object v6, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 478
    .line 479
    invoke-virtual {v1, v5, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 480
    .line 481
    .line 482
    const-string v5, "manufacturer"

    .line 483
    .line 484
    sget-object v6, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    .line 485
    .line 486
    invoke-virtual {v1, v5, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 487
    .line 488
    .line 489
    const-string v5, "androidVersion"

    .line 490
    .line 491
    new-instance v6, Ljava/lang/StringBuilder;

    .line 492
    .line 493
    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 494
    .line 495
    .line 496
    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 497
    .line 498
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 499
    .line 500
    .line 501
    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 502
    .line 503
    .line 504
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 505
    .line 506
    .line 507
    move-result-object v6

    .line 508
    invoke-virtual {v1, v5, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 509
    .line 510
    .line 511
    const-string v5, "osVersion"

    .line 512
    .line 513
    sget-object v6, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    .line 514
    .line 515
    invoke-virtual {v1, v5, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 516
    .line 517
    .line 518
    :catch_0
    :try_start_2
    new-instance v5, Landroid/util/DisplayMetrics;

    .line 519
    .line 520
    invoke-direct {v5}, Landroid/util/DisplayMetrics;-><init>()V

    .line 521
    .line 522
    .line 523
    const-string v6, "window"

    .line 524
    .line 525
    invoke-virtual {p1, v6}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 526
    .line 527
    .line 528
    move-result-object v6

    .line 529
    check-cast v6, Landroid/view/WindowManager;

    .line 530
    .line 531
    invoke-interface {v6}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    .line 532
    .line 533
    .line 534
    move-result-object v6

    .line 535
    invoke-virtual {v6, v5}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 536
    .line 537
    .line 538
    const-string v6, "screenWidth"

    .line 539
    .line 540
    new-instance v7, Ljava/lang/StringBuilder;

    .line 541
    .line 542
    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 543
    .line 544
    .line 545
    iget v8, v5, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 546
    .line 547
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 548
    .line 549
    .line 550
    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 551
    .line 552
    .line 553
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 554
    .line 555
    .line 556
    move-result-object v7

    .line 557
    invoke-virtual {v1, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 558
    .line 559
    .line 560
    const-string v6, "screenHeight"

    .line 561
    .line 562
    new-instance v7, Ljava/lang/StringBuilder;

    .line 563
    .line 564
    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 565
    .line 566
    .line 567
    iget v8, v5, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 568
    .line 569
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 570
    .line 571
    .line 572
    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 573
    .line 574
    .line 575
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 576
    .line 577
    .line 578
    move-result-object v7

    .line 579
    invoke-virtual {v1, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 580
    .line 581
    .line 582
    const-string v6, "screenDpi"

    .line 583
    .line 584
    new-instance v7, Ljava/lang/StringBuilder;

    .line 585
    .line 586
    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 587
    .line 588
    .line 589
    iget v5, v5, Landroid/util/DisplayMetrics;->densityDpi:I

    .line 590
    .line 591
    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 592
    .line 593
    .line 594
    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 595
    .line 596
    .line 597
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 598
    .line 599
    .line 600
    move-result-object v2

    .line 601
    invoke-virtual {v1, v6, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 602
    .line 603
    .line 604
    :catch_1
    :try_start_3
    const-string v2, "isNew"
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    .line 605
    .line 606
    :try_start_4
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 607
    .line 608
    .line 609
    move-result-object v5

    .line 610
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 611
    .line 612
    .line 613
    move-result-object v6

    .line 614
    const/16 v7, 0x8

    .line 615
    .line 616
    invoke-virtual {v5, v6, v7}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    .line 617
    .line 618
    .line 619
    move-result-object v5

    .line 620
    iget-wide v6, v5, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    .line 621
    .line 622
    iget-wide v8, v5, Landroid/content/pm/PackageInfo;->firstInstallTime:J
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    .line 623
    .line 624
    sub-long/2addr v6, v8

    .line 625
    const-wide/32 v8, 0x186a0

    .line 626
    .line 627
    .line 628
    cmp-long v5, v6, v8

    .line 629
    .line 630
    if-gtz v5, :cond_b

    .line 631
    .line 632
    :try_start_5
    const-string v5, "true"

    .line 633
    .line 634
    goto :goto_5

    .line 635
    :catch_2
    :cond_b
    const-string v5, "false"

    .line 636
    .line 637
    :goto_5
    invoke-virtual {v1, v2, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 638
    .line 639
    .line 640
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 641
    .line 642
    .line 643
    move-result-object v2

    .line 644
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 645
    .line 646
    .line 647
    move-result-object p1

    .line 648
    invoke-virtual {v2, p1}, Landroid/content/pm/PackageManager;->getInstallerPackageName(Ljava/lang/String;)Ljava/lang/String;

    .line 649
    .line 650
    .line 651
    move-result-object p1

    .line 652
    if-eqz p1, :cond_c

    .line 653
    .line 654
    const-string v2, ""

    .line 655
    .line 656
    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 657
    .line 658
    .line 659
    move-result v2

    .line 660
    if-eqz v2, :cond_d

    .line 661
    .line 662
    :cond_c
    const-string p1, "unknown"

    .line 663
    .line 664
    :cond_d
    const-string v2, "installer"

    .line 665
    .line 666
    invoke-virtual {v1, v2, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3

    .line 667
    .line 668
    .line 669
    :catch_3
    new-instance p1, Ldt0;

    .line 670
    .line 671
    sget-object v2, Lay0;->b:Lay0$a;

    .line 672
    .line 673
    const-string v5, "activate"

    .line 674
    .line 675
    invoke-direct {p1, v5, v2}, Ldt0;-><init>(Ljava/lang/String;Ley0;)V

    .line 676
    .line 677
    .line 678
    iget-object v2, p1, Ldt0;->b:Ljava/util/HashMap;

    .line 679
    .line 680
    invoke-virtual {v2, v1}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    .line 681
    .line 682
    .line 683
    invoke-static {p1}, Lfy0;->d(Ldt0;)V

    .line 684
    .line 685
    .line 686
    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 687
    .line 688
    .line 689
    move-result-object p1

    .line 690
    invoke-interface {p1, v4, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 691
    .line 692
    .line 693
    move-result-object p1

    .line 694
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 695
    .line 696
    .line 697
    goto :goto_6

    .line 698
    :catchall_0
    move-exception p1

    .line 699
    :try_start_6
    monitor-exit v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 700
    throw p1

    .line 701
    :cond_e
    :goto_6
    return-void
.end method

.method public final l()V
    .locals 23

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    const/4 v2, -0x1

    .line 4
    const/16 v3, 0x8

    .line 5
    .line 6
    const/4 v4, 0x1

    .line 7
    invoke-super/range {p0 .. p0}, Lcom/mxtech/videoplayer/e;->l()V

    .line 8
    .line 9
    .line 10
    const-class v0, Lcom/mxtech/videoplayer/pro/ActivityWelcomeMX;

    .line 11
    .line 12
    sput-object v0, LuO0;->B:Ljava/lang/Class;

    .line 13
    .line 14
    invoke-static/range {p0 .. p0}, LPf;->e(Lcom/mxtech/videoplayer/e;)V

    .line 15
    .line 16
    .line 17
    sput-boolean v4, LPf;->e:Z

    .line 18
    .line 19
    const/4 v5, 0x0

    .line 20
    sput-boolean v5, LAN;->G:Z

    .line 21
    .line 22
    invoke-static {}, LAN;->o()Z

    .line 23
    .line 24
    .line 25
    move-result v0

    .line 26
    if-eqz v0, :cond_35

    .line 27
    .line 28
    sget-object v0, Lcom/mxtech/videoplayer/L;->a:Lk8;

    .line 29
    .line 30
    const-string v6, ""

    .line 31
    .line 32
    const-string v7, "omxdecoder.2"

    .line 33
    .line 34
    invoke-virtual/range {p0 .. p0}, LlV;->getResources()Landroid/content/res/Resources;

    .line 35
    .line 36
    .line 37
    move-result-object v0

    .line 38
    move-object v8, v0

    .line 39
    check-cast v8, Lmk0;

    .line 40
    .line 41
    iget-object v8, v8, Lmk0;->a:Landroid/content/res/Resources;

    .line 42
    .line 43
    const v9, 0x7f070a7c

    .line 44
    .line 45
    .line 46
    invoke-virtual {v8, v9}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    .line 47
    .line 48
    .line 49
    move-result v8

    .line 50
    sput v8, Lcom/mxtech/videoplayer/L;->f:I

    .line 51
    .line 52
    check-cast v0, Lmk0;

    .line 53
    .line 54
    iget-object v0, v0, Lmk0;->a:Landroid/content/res/Resources;

    .line 55
    .line 56
    const v8, 0x7f070a7b

    .line 57
    .line 58
    .line 59
    invoke-virtual {v0, v8}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    .line 60
    .line 61
    .line 62
    move-result v8

    .line 63
    sput v8, Lcom/mxtech/videoplayer/L;->g:I

    .line 64
    .line 65
    const v8, 0x7f07054b

    .line 66
    .line 67
    .line 68
    invoke-virtual {v0, v8}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    .line 69
    .line 70
    .line 71
    move-result v8

    .line 72
    sput v8, Lcom/mxtech/videoplayer/L;->h:I

    .line 73
    .line 74
    const v8, 0x7f07054c

    .line 75
    .line 76
    .line 77
    invoke-virtual {v0, v8}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    .line 78
    .line 79
    .line 80
    move-result v8

    .line 81
    sput v8, Lcom/mxtech/videoplayer/L;->i:I

    .line 82
    .line 83
    const v8, 0x7f0701ec

    .line 84
    .line 85
    .line 86
    invoke-virtual {v0, v8}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    .line 87
    .line 88
    .line 89
    move-result v9

    .line 90
    sput v9, Lcom/mxtech/videoplayer/L;->j:I

    .line 91
    .line 92
    invoke-virtual {v0, v8}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    .line 93
    .line 94
    .line 95
    move-result v0

    .line 96
    sput v0, Lcom/mxtech/videoplayer/L;->k:I

    .line 97
    .line 98
    const-string v0, "audio"

    .line 99
    .line 100
    invoke-virtual {v1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 101
    .line 102
    .line 103
    move-result-object v0

    .line 104
    check-cast v0, Landroid/media/AudioManager;

    .line 105
    .line 106
    sput-object v0, Lcom/mxtech/videoplayer/L;->m:Landroid/media/AudioManager;

    .line 107
    .line 108
    const/4 v8, 0x3

    .line 109
    invoke-virtual {v0, v8}, Landroid/media/AudioManager;->getStreamMaxVolume(I)I

    .line 110
    .line 111
    .line 112
    move-result v0

    .line 113
    sput v0, Lcom/mxtech/videoplayer/L;->n:I

    .line 114
    .line 115
    const/16 v8, 0x28

    .line 116
    .line 117
    if-le v0, v8, :cond_2

    .line 118
    .line 119
    div-int/lit8 v9, v0, 0x14

    .line 120
    .line 121
    const/4 v10, 0x1

    .line 122
    :goto_0
    if-lez v9, :cond_1

    .line 123
    .line 124
    sget v11, Lcom/mxtech/videoplayer/L;->n:I

    .line 125
    .line 126
    rem-int v12, v11, v9

    .line 127
    .line 128
    if-nez v12, :cond_0

    .line 129
    .line 130
    div-int/2addr v11, v9

    .line 131
    if-gt v11, v8, :cond_1

    .line 132
    .line 133
    move v10, v9

    .line 134
    move v0, v11

    .line 135
    :cond_0
    add-int/2addr v9, v2

    .line 136
    goto :goto_0

    .line 137
    :cond_1
    sput v0, Lcom/mxtech/videoplayer/L;->o:I

    .line 138
    .line 139
    sput v10, Lcom/mxtech/videoplayer/L;->p:I

    .line 140
    .line 141
    goto :goto_1

    .line 142
    :cond_2
    sput v0, Lcom/mxtech/videoplayer/L;->o:I

    .line 143
    .line 144
    sput v4, Lcom/mxtech/videoplayer/L;->p:I

    .line 145
    .line 146
    :goto_1
    const/4 v8, 0x0

    .line 147
    const/4 v9, 0x4

    .line 148
    const/16 v10, 0x100

    .line 149
    .line 150
    :try_start_0
    const-string v0, "com.ti.omap_enhancement"

    .line 151
    .line 152
    const-string v11, "ro.board.platform"

    .line 153
    .line 154
    sget v12, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 155
    .line 156
    const/16 v13, 0x1a

    .line 157
    .line 158
    if-lt v12, v13, :cond_3

    .line 159
    .line 160
    invoke-static {v1, v0}, Lcom/mxtech/videoplayer/L;->p(Lcom/mxtech/videoplayer/pro/App;Ljava/lang/String;)Ljava/lang/String;

    .line 161
    .line 162
    .line 163
    move-result-object v0

    .line 164
    invoke-static {v1, v11}, Lcom/mxtech/videoplayer/L;->p(Lcom/mxtech/videoplayer/pro/App;Ljava/lang/String;)Ljava/lang/String;

    .line 165
    .line 166
    .line 167
    move-result-object v11

    .line 168
    move-object v12, v8

    .line 169
    goto :goto_2

    .line 170
    :cond_3
    new-instance v12, Ljava/io/FileInputStream;

    .line 171
    .line 172
    const-string v13, "/system/build.prop"

    .line 173
    .line 174
    invoke-direct {v12, v13}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    .line 175
    .line 176
    .line 177
    new-instance v13, Ljava/util/Properties;

    .line 178
    .line 179
    invoke-direct {v13}, Ljava/util/Properties;-><init>()V

    .line 180
    .line 181
    .line 182
    invoke-virtual {v13, v12}, Ljava/util/Properties;->load(Ljava/io/InputStream;)V

    .line 183
    .line 184
    .line 185
    invoke-virtual {v13, v0}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    .line 186
    .line 187
    .line 188
    move-result-object v0

    .line 189
    invoke-virtual {v13, v11}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    .line 190
    .line 191
    .line 192
    move-result-object v11
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 193
    :goto_2
    :try_start_1
    const-string v13, "true"

    .line 194
    .line 195
    invoke-virtual {v13, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 196
    .line 197
    .line 198
    move-result v0

    .line 199
    if-eqz v0, :cond_4

    .line 200
    .line 201
    sget v0, Lcom/mxtech/videoplayer/L;->e:I

    .line 202
    .line 203
    or-int/2addr v0, v9

    .line 204
    sput v0, Lcom/mxtech/videoplayer/L;->e:I

    .line 205
    .line 206
    goto :goto_3

    .line 207
    :catchall_0
    move-exception v0

    .line 208
    goto/16 :goto_7

    .line 209
    .line 210
    :cond_4
    :goto_3
    if-eqz v11, :cond_e

    .line 211
    .line 212
    invoke-virtual {v11}, Ljava/lang/String;->length()I

    .line 213
    .line 214
    .line 215
    move-result v0

    .line 216
    if-lez v0, :cond_e

    .line 217
    .line 218
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 219
    .line 220
    invoke-virtual {v11, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 221
    .line 222
    .line 223
    move-result-object v0

    .line 224
    invoke-virtual {v0, v5}, Ljava/lang/String;->charAt(I)C

    .line 225
    .line 226
    .line 227
    move-result v11

    .line 228
    const/16 v13, 0x61

    .line 229
    .line 230
    if-eq v11, v13, :cond_d

    .line 231
    .line 232
    const/16 v13, 0x65

    .line 233
    .line 234
    if-eq v11, v13, :cond_c

    .line 235
    .line 236
    const/16 v13, 0x6d

    .line 237
    .line 238
    if-eq v11, v13, :cond_9

    .line 239
    .line 240
    const/16 v13, 0x6f

    .line 241
    .line 242
    if-eq v11, v13, :cond_7

    .line 243
    .line 244
    packed-switch v11, :pswitch_data_0

    .line 245
    .line 246
    .line 247
    goto/16 :goto_4

    .line 248
    .line 249
    :pswitch_0
    const-string v11, "s5pc1"

    .line 250
    .line 251
    invoke-virtual {v0, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 252
    .line 253
    .line 254
    move-result v11

    .line 255
    if-eqz v11, :cond_5

    .line 256
    .line 257
    sget v0, Lcom/mxtech/videoplayer/L;->e:I

    .line 258
    .line 259
    or-int/lit16 v0, v0, 0x80

    .line 260
    .line 261
    sput v0, Lcom/mxtech/videoplayer/L;->e:I

    .line 262
    .line 263
    goto/16 :goto_4

    .line 264
    .line 265
    :cond_5
    const-string v11, "s5pc2"

    .line 266
    .line 267
    invoke-virtual {v0, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 268
    .line 269
    .line 270
    move-result v0

    .line 271
    if-eqz v0, :cond_e

    .line 272
    .line 273
    sget v0, Lcom/mxtech/videoplayer/L;->e:I

    .line 274
    .line 275
    or-int/2addr v0, v10

    .line 276
    sput v0, Lcom/mxtech/videoplayer/L;->e:I

    .line 277
    .line 278
    goto/16 :goto_4

    .line 279
    .line 280
    :pswitch_1
    const-string v11, "rk3399"

    .line 281
    .line 282
    invoke-virtual {v0, v11}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 283
    .line 284
    .line 285
    move-result v0

    .line 286
    if-eqz v0, :cond_e

    .line 287
    .line 288
    sget v0, Lcom/mxtech/videoplayer/L;->e:I

    .line 289
    .line 290
    or-int/lit16 v0, v0, 0x2000

    .line 291
    .line 292
    sput v0, Lcom/mxtech/videoplayer/L;->e:I

    .line 293
    .line 294
    goto/16 :goto_4

    .line 295
    .line 296
    :pswitch_2
    const-string v11, "qsd8k"

    .line 297
    .line 298
    invoke-virtual {v0, v11}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 299
    .line 300
    .line 301
    move-result v11

    .line 302
    if-eqz v11, :cond_6

    .line 303
    .line 304
    sget v0, Lcom/mxtech/videoplayer/L;->e:I

    .line 305
    .line 306
    or-int/lit16 v0, v0, 0x408

    .line 307
    .line 308
    sput v0, Lcom/mxtech/videoplayer/L;->e:I

    .line 309
    .line 310
    goto/16 :goto_4

    .line 311
    .line 312
    :cond_6
    const-string v11, "qsd"

    .line 313
    .line 314
    invoke-virtual {v0, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 315
    .line 316
    .line 317
    move-result v0

    .line 318
    if-eqz v0, :cond_e

    .line 319
    .line 320
    sget v0, Lcom/mxtech/videoplayer/L;->e:I

    .line 321
    .line 322
    or-int/lit16 v0, v0, 0x400

    .line 323
    .line 324
    sput v0, Lcom/mxtech/videoplayer/L;->e:I

    .line 325
    .line 326
    goto/16 :goto_4

    .line 327
    .line 328
    :cond_7
    const-string v11, "omap3"

    .line 329
    .line 330
    invoke-virtual {v0, v11}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 331
    .line 332
    .line 333
    move-result v11

    .line 334
    if-eqz v11, :cond_8

    .line 335
    .line 336
    sget v0, Lcom/mxtech/videoplayer/L;->e:I

    .line 337
    .line 338
    or-int/lit8 v0, v0, 0x20

    .line 339
    .line 340
    sput v0, Lcom/mxtech/videoplayer/L;->e:I

    .line 341
    .line 342
    goto :goto_4

    .line 343
    :cond_8
    const-string v11, "omap4"

    .line 344
    .line 345
    invoke-virtual {v0, v11}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 346
    .line 347
    .line 348
    move-result v0

    .line 349
    if-eqz v0, :cond_e

    .line 350
    .line 351
    sget v0, Lcom/mxtech/videoplayer/L;->e:I

    .line 352
    .line 353
    or-int/lit8 v0, v0, 0x40

    .line 354
    .line 355
    sput v0, Lcom/mxtech/videoplayer/L;->e:I

    .line 356
    .line 357
    sget v0, Lm30;->a:I

    .line 358
    .line 359
    const/16 v11, 0x1e

    .line 360
    .line 361
    if-ne v0, v11, :cond_e

    .line 362
    .line 363
    sget v0, Lcom/mxtech/videoplayer/L;->e:I

    .line 364
    .line 365
    const/high16 v11, 0x10000000

    .line 366
    .line 367
    or-int/2addr v0, v11

    .line 368
    sput v0, Lcom/mxtech/videoplayer/L;->e:I

    .line 369
    .line 370
    goto :goto_4

    .line 371
    :cond_9
    const-string v11, "msm7x30"

    .line 372
    .line 373
    invoke-virtual {v0, v11}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 374
    .line 375
    .line 376
    move-result v11

    .line 377
    if-eqz v11, :cond_a

    .line 378
    .line 379
    sget v0, Lcom/mxtech/videoplayer/L;->e:I

    .line 380
    .line 381
    or-int/lit16 v0, v0, 0x410

    .line 382
    .line 383
    sput v0, Lcom/mxtech/videoplayer/L;->e:I

    .line 384
    .line 385
    goto :goto_4

    .line 386
    :cond_a
    const-string v11, "msm"

    .line 387
    .line 388
    invoke-virtual {v0, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 389
    .line 390
    .line 391
    move-result v11

    .line 392
    if-eqz v11, :cond_b

    .line 393
    .line 394
    sget v0, Lcom/mxtech/videoplayer/L;->e:I

    .line 395
    .line 396
    or-int/lit16 v0, v0, 0x400

    .line 397
    .line 398
    sput v0, Lcom/mxtech/videoplayer/L;->e:I

    .line 399
    .line 400
    goto :goto_4

    .line 401
    :cond_b
    const-string v11, "mt"

    .line 402
    .line 403
    invoke-virtual {v0, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 404
    .line 405
    .line 406
    move-result v0

    .line 407
    if-eqz v0, :cond_e

    .line 408
    .line 409
    sget v0, Lcom/mxtech/videoplayer/L;->e:I

    .line 410
    .line 411
    or-int/lit16 v0, v0, 0x1000

    .line 412
    .line 413
    sput v0, Lcom/mxtech/videoplayer/L;->e:I

    .line 414
    .line 415
    goto :goto_4

    .line 416
    :cond_c
    const-string v11, "exynos"

    .line 417
    .line 418
    invoke-virtual {v0, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 419
    .line 420
    .line 421
    move-result v0

    .line 422
    if-eqz v0, :cond_e

    .line 423
    .line 424
    sget v0, Lcom/mxtech/videoplayer/L;->e:I

    .line 425
    .line 426
    or-int/2addr v0, v10

    .line 427
    sput v0, Lcom/mxtech/videoplayer/L;->e:I

    .line 428
    .line 429
    goto :goto_4

    .line 430
    :cond_d
    const-string v11, "apq"

    .line 431
    .line 432
    invoke-virtual {v0, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 433
    .line 434
    .line 435
    move-result v0

    .line 436
    if-eqz v0, :cond_e

    .line 437
    .line 438
    sget v0, Lcom/mxtech/videoplayer/L;->e:I

    .line 439
    .line 440
    or-int/lit16 v0, v0, 0x400

    .line 441
    .line 442
    sput v0, Lcom/mxtech/videoplayer/L;->e:I

    .line 443
    .line 444
    :cond_e
    :goto_4
    sget-object v0, LlV;->A:LM90;

    .line 445
    .line 446
    iget-object v0, v0, LM90;->d:Landroid/content/SharedPreferences;

    .line 447
    .line 448
    invoke-interface {v0, v7}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    .line 449
    .line 450
    .line 451
    move-result v0

    .line 452
    if-nez v0, :cond_12

    .line 453
    .line 454
    sget v0, Lcom/mxtech/videoplayer/L;->e:I

    .line 455
    .line 456
    and-int/2addr v0, v3

    .line 457
    if-eqz v0, :cond_10

    .line 458
    .line 459
    sget v0, Lm30;->a:I

    .line 460
    .line 461
    const/16 v11, 0x3d

    .line 462
    .line 463
    if-ne v0, v11, :cond_f

    .line 464
    .line 465
    sget-object v0, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    .line 466
    .line 467
    const-string v11, "2.3.6"

    .line 468
    .line 469
    invoke-virtual {v0, v11}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    .line 470
    .line 471
    .line 472
    move-result v0

    .line 473
    if-gez v0, :cond_12

    .line 474
    .line 475
    :cond_f
    invoke-static {}, Lcom/mxtech/videoplayer/L;->g()V

    .line 476
    .line 477
    .line 478
    goto :goto_5

    .line 479
    :cond_10
    sget v0, Lm30;->a:I

    .line 480
    .line 481
    const/16 v11, 0xbe

    .line 482
    .line 483
    if-ne v0, v11, :cond_11

    .line 484
    .line 485
    invoke-static {}, Lcom/mxtech/videoplayer/L;->g()V

    .line 486
    .line 487
    .line 488
    goto :goto_5

    .line 489
    :cond_11
    const/16 v11, 0xdc

    .line 490
    .line 491
    if-ne v0, v11, :cond_12

    .line 492
    .line 493
    invoke-static {}, Lcom/mxtech/videoplayer/L;->g()V

    .line 494
    .line 495
    .line 496
    :cond_12
    :goto_5
    sget v0, Lm30;->b:I

    .line 497
    .line 498
    const/16 v11, 0x2738

    .line 499
    .line 500
    const/high16 v13, 0x40000

    .line 501
    .line 502
    if-ne v0, v11, :cond_13

    .line 503
    .line 504
    const-string v0, "Google"

    .line 505
    .line 506
    sget-object v11, Landroid/os/Build;->BRAND:Ljava/lang/String;

    .line 507
    .line 508
    invoke-virtual {v0, v11}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 509
    .line 510
    .line 511
    move-result v0

    .line 512
    if-nez v0, :cond_14

    .line 513
    .line 514
    sget v0, Lcom/mxtech/videoplayer/L;->e:I

    .line 515
    .line 516
    or-int/2addr v0, v13

    .line 517
    sput v0, Lcom/mxtech/videoplayer/L;->e:I

    .line 518
    .line 519
    goto :goto_6

    .line 520
    :cond_13
    sget v0, Lm30;->a:I

    .line 521
    .line 522
    const/16 v11, 0x2b

    .line 523
    .line 524
    if-ne v0, v11, :cond_14

    .line 525
    .line 526
    sget v0, Lcom/mxtech/videoplayer/L;->e:I

    .line 527
    .line 528
    or-int/2addr v0, v13

    .line 529
    sput v0, Lcom/mxtech/videoplayer/L;->e:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 530
    .line 531
    :cond_14
    :goto_6
    if-eqz v12, :cond_16

    .line 532
    .line 533
    :try_start_2
    invoke-virtual {v12}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 534
    .line 535
    .line 536
    goto :goto_9

    .line 537
    :catch_0
    move-exception v0

    .line 538
    goto :goto_8

    .line 539
    :goto_7
    if-eqz v12, :cond_15

    .line 540
    .line 541
    :try_start_3
    invoke-virtual {v12}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    .line 542
    .line 543
    .line 544
    :catch_1
    :cond_15
    :try_start_4
    throw v0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 545
    :goto_8
    const-string v11, "MX"

    .line 546
    .line 547
    invoke-static {v11, v6, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 548
    .line 549
    .line 550
    :catch_2
    :cond_16
    :goto_9
    sget-object v0, LlV;->A:LM90;

    .line 551
    .line 552
    invoke-virtual/range {p0 .. p0}, LlV;->getResources()Landroid/content/res/Resources;

    .line 553
    .line 554
    .line 555
    move-result-object v11

    .line 556
    iget-object v12, v0, LM90;->d:Landroid/content/SharedPreferences;

    .line 557
    .line 558
    const-string v13, "log_opensubtitles"

    .line 559
    .line 560
    invoke-interface {v12, v13, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 561
    .line 562
    .line 563
    move-result v12

    .line 564
    sput-boolean v12, LV90;->W0:Z

    .line 565
    .line 566
    sget-object v12, LlV;->A:LM90;

    .line 567
    .line 568
    iget-object v12, v12, LM90;->d:Landroid/content/SharedPreferences;

    .line 569
    .line 570
    const-string v13, "http_user_agent.2"

    .line 571
    .line 572
    invoke-interface {v12, v13, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 573
    .line 574
    .line 575
    move-result-object v12

    .line 576
    if-eqz v12, :cond_17

    .line 577
    .line 578
    invoke-virtual {v12}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 579
    .line 580
    .line 581
    move-result-object v12

    .line 582
    invoke-virtual {v12}, Ljava/lang/String;->length()I

    .line 583
    .line 584
    .line 585
    move-result v13

    .line 586
    if-lez v13, :cond_17

    .line 587
    .line 588
    goto :goto_a

    .line 589
    :cond_17
    invoke-static {}, LV90;->h()Ljava/lang/String;

    .line 590
    .line 591
    .line 592
    move-result-object v12

    .line 593
    :goto_a
    sput-object v12, LV90;->q:Ljava/lang/String;

    .line 594
    .line 595
    const-string v12, "keep_screen_on"

    .line 596
    .line 597
    iget-object v13, v0, LM90;->d:Landroid/content/SharedPreferences;

    .line 598
    .line 599
    invoke-interface {v13, v12, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 600
    .line 601
    .line 602
    move-result v12

    .line 603
    sput-boolean v12, LV90;->E0:Z

    .line 604
    .line 605
    const-string v12, "back_to_list"

    .line 606
    .line 607
    invoke-interface {v13, v12, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 608
    .line 609
    .line 610
    move-result v12

    .line 611
    sput-boolean v12, LV90;->F0:Z

    .line 612
    .line 613
    const-string v12, "shuffle"

    .line 614
    .line 615
    invoke-interface {v13, v12, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 616
    .line 617
    .line 618
    move-result v12

    .line 619
    sput-boolean v12, LV90;->G0:Z

    .line 620
    .line 621
    const-string v12, "loop.2"

    .line 622
    .line 623
    invoke-interface {v13, v12, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    .line 624
    .line 625
    .line 626
    move-result v12

    .line 627
    sput v12, LV90;->H0:I

    .line 628
    .line 629
    const-string v12, "smart_prev"

    .line 630
    .line 631
    invoke-interface {v13, v12, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 632
    .line 633
    .line 634
    move-result v12

    .line 635
    sput-boolean v12, LV90;->I0:Z

    .line 636
    .line 637
    const-string v12, "use_speedup_tricks"

    .line 638
    .line 639
    invoke-interface {v13, v12, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 640
    .line 641
    .line 642
    move-result v12

    .line 643
    sput-boolean v12, LV90;->J0:Z

    .line 644
    .line 645
    sget-object v12, LlV;->A:LM90;

    .line 646
    .line 647
    iget-object v12, v12, LM90;->d:Landroid/content/SharedPreferences;

    .line 648
    .line 649
    const-string v14, "list.sorts"

    .line 650
    .line 651
    move-object/from16 v16, v11

    .line 652
    .line 653
    const-wide/16 v10, 0x0

    .line 654
    .line 655
    invoke-interface {v12, v14, v10, v11}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    .line 656
    .line 657
    .line 658
    move-result-wide v17

    .line 659
    const-wide/16 v19, 0xff

    .line 660
    .line 661
    cmp-long v12, v17, v10

    .line 662
    .line 663
    if-eqz v12, :cond_1b

    .line 664
    .line 665
    const/4 v12, 0x0

    .line 666
    :goto_b
    if-ge v12, v3, :cond_19

    .line 667
    .line 668
    mul-int/lit8 v14, v12, 0x8

    .line 669
    .line 670
    shr-long v21, v17, v14

    .line 671
    .line 672
    cmp-long v14, v21, v10

    .line 673
    .line 674
    if-nez v14, :cond_18

    .line 675
    .line 676
    goto :goto_c

    .line 677
    :cond_18
    add-int/2addr v12, v4

    .line 678
    goto :goto_b

    .line 679
    :cond_19
    :goto_c
    new-array v14, v12, [I

    .line 680
    .line 681
    sput-object v14, LV90;->b:[I

    .line 682
    .line 683
    const/4 v14, 0x0

    .line 684
    :goto_d
    if-ge v14, v12, :cond_1c

    .line 685
    .line 686
    mul-int/lit8 v21, v14, 0x8

    .line 687
    .line 688
    shr-long v21, v17, v21

    .line 689
    .line 690
    and-long v10, v21, v19

    .line 691
    .line 692
    long-to-int v11, v10

    .line 693
    and-int/lit16 v10, v11, 0x80

    .line 694
    .line 695
    if-eqz v10, :cond_1a

    .line 696
    .line 697
    and-int/lit16 v10, v11, -0x81

    .line 698
    .line 699
    neg-int v11, v10

    .line 700
    :cond_1a
    sget-object v10, LV90;->b:[I

    .line 701
    .line 702
    aput v11, v10, v14

    .line 703
    .line 704
    add-int/2addr v14, v4

    .line 705
    const-wide/16 v10, 0x0

    .line 706
    .line 707
    goto :goto_d

    .line 708
    :cond_1b
    invoke-static {v9}, LV90;->n(I)[I

    .line 709
    .line 710
    .line 711
    move-result-object v10

    .line 712
    sput-object v10, LV90;->b:[I

    .line 713
    .line 714
    :cond_1c
    sget-object v10, LlV;->A:LM90;

    .line 715
    .line 716
    iget-object v10, v10, LM90;->d:Landroid/content/SharedPreferences;

    .line 717
    .line 718
    const-string v11, "list.fields.2"

    .line 719
    .line 720
    invoke-interface {v10, v11}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    .line 721
    .line 722
    .line 723
    move-result v10

    .line 724
    if-eqz v10, :cond_1d

    .line 725
    .line 726
    sget-object v10, LlV;->A:LM90;

    .line 727
    .line 728
    iget-object v10, v10, LM90;->d:Landroid/content/SharedPreferences;

    .line 729
    .line 730
    invoke-interface {v10, v11, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    .line 731
    .line 732
    .line 733
    move-result v10

    .line 734
    goto :goto_e

    .line 735
    :cond_1d
    sget-object v10, LlV;->A:LM90;

    .line 736
    .line 737
    iget-object v10, v10, LM90;->d:Landroid/content/SharedPreferences;

    .line 738
    .line 739
    const-string v11, "list.fields"

    .line 740
    .line 741
    invoke-interface {v10, v11}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    .line 742
    .line 743
    .line 744
    move-result v10

    .line 745
    if-eqz v10, :cond_1e

    .line 746
    .line 747
    sget-object v10, LlV;->A:LM90;

    .line 748
    .line 749
    iget-object v10, v10, LM90;->d:Landroid/content/SharedPreferences;

    .line 750
    .line 751
    invoke-interface {v10, v11, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    .line 752
    .line 753
    .line 754
    move-result v10

    .line 755
    const/16 v11, 0x100

    .line 756
    .line 757
    or-int/2addr v10, v11

    .line 758
    goto :goto_e

    .line 759
    :cond_1e
    const/16 v11, 0x100

    .line 760
    .line 761
    sget-object v10, LlV;->A:LM90;

    .line 762
    .line 763
    iget-object v10, v10, LM90;->d:Landroid/content/SharedPreferences;

    .line 764
    .line 765
    const-string v12, "thumbnail"

    .line 766
    .line 767
    invoke-interface {v10, v12, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 768
    .line 769
    .line 770
    move-result v10

    .line 771
    if-eqz v10, :cond_1f

    .line 772
    .line 773
    const/16 v10, 0x101

    .line 774
    .line 775
    goto :goto_e

    .line 776
    :cond_1f
    const/16 v10, 0x100

    .line 777
    .line 778
    :goto_e
    move-object/from16 v11, p0

    invoke-static {v11, v13, v10}, Lcom/ds/player/MkvMediaHelper;->initStartup(Landroid/content/Context;Landroid/content/SharedPreferences;I)I

    move-result v10

    sput v10, LV90;->e:I

    .line 779
    .line 780
    const-string v10, "list.draw_playtime_over_thumbnail"

    .line 781
    .line 782
    invoke-interface {v13, v10, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 783
    .line 784
    .line 785
    move-result v10

    .line 786
    sput-boolean v10, LV90;->f:Z

    .line 787
    .line 788
    invoke-static {}, LV90;->b0()V

    .line 789
    .line 790
    .line 791
    const-string v10, "list.view"

    .line 792
    .line 793
    invoke-interface {v13, v10, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    .line 794
    .line 795
    .line 796
    move-result v10

    .line 797
    sput v10, LV90;->h:I

    .line 798
    .line 799
    const-string v10, "selection_mode"

    .line 800
    .line 801
    invoke-interface {v13, v10, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 802
    .line 803
    .line 804
    move-result v10

    .line 805
    sput-boolean v10, LV90;->i:Z

    .line 806
    .line 807
    const-string v10, "list.last_media_typeface"

    .line 808
    .line 809
    invoke-interface {v13, v10, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    .line 810
    .line 811
    .line 812
    move-result v10

    .line 813
    sput v10, LV90;->j:I

    .line 814
    .line 815
    const-string v10, "grid"

    .line 816
    .line 817
    invoke-interface {v13, v10, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 818
    .line 819
    .line 820
    move-result v10

    .line 821
    sput-boolean v10, LV90;->l:Z

    .line 822
    .line 823
    const-string v10, "is_new_theme"

    .line 824
    .line 825
    invoke-interface {v13, v10, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 826
    .line 827
    .line 828
    move-result v10

    .line 829
    sput-boolean v10, LV90;->K0:Z

    .line 830
    .line 831
    invoke-static {}, LV90;->c0()V

    .line 832
    .line 833
    .line 834
    const-string v10, "allow_edits"

    .line 835
    .line 836
    invoke-interface {v13, v10, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 837
    .line 838
    .line 839
    move-result v10

    .line 840
    sput-boolean v10, LV90;->m:Z

    .line 841
    .line 842
    sget-object v10, LlV;->A:LM90;

    .line 843
    .line 844
    iget-object v10, v10, LM90;->d:Landroid/content/SharedPreferences;

    .line 845
    .line 846
    const-string v11, "new_tagged_period"

    .line 847
    .line 848
    invoke-interface {v10, v11, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 849
    .line 850
    .line 851
    move-result-object v10

    .line 852
    if-eqz v10, :cond_20

    .line 853
    .line 854
    :try_start_5
    invoke-static {v10}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    .line 855
    .line 856
    .line 857
    move-result-wide v10
    :try_end_5
    .catch Ljava/lang/NumberFormatException; {:try_start_5 .. :try_end_5} :catch_3

    .line 858
    const-wide/32 v14, 0x5265c00

    .line 859
    .line 860
    .line 861
    mul-long v10, v10, v14

    .line 862
    .line 863
    goto :goto_f

    .line 864
    :catch_3
    :cond_20
    const-wide/32 v10, 0x240c8400

    .line 865
    .line 866
    .line 867
    :goto_f
    sput-wide v10, LV90;->n:J

    .line 868
    .line 869
    const-string v10, "delete_subtitle_files_together"

    .line 870
    .line 871
    invoke-interface {v13, v10, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 872
    .line 873
    .line 874
    move-result v10

    .line 875
    sput-boolean v10, LV90;->o:Z

    .line 876
    .line 877
    sget-object v10, LlV;->A:LM90;

    .line 878
    .line 879
    iget-object v10, v10, LM90;->d:Landroid/content/SharedPreferences;

    .line 880
    .line 881
    const-string v11, "audio_fade_in_on_start"

    .line 882
    .line 883
    invoke-interface {v10, v11, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 884
    .line 885
    .line 886
    move-result v10

    .line 887
    sget-object v11, LlV;->A:LM90;

    .line 888
    .line 889
    iget-object v11, v11, LM90;->d:Landroid/content/SharedPreferences;

    .line 890
    .line 891
    const-string v12, "audio_fade_in_on_seek"

    .line 892
    .line 893
    invoke-interface {v11, v12, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 894
    .line 895
    .line 896
    move-result v11

    .line 897
    const/4 v12, 0x2

    .line 898
    if-eqz v11, :cond_21

    .line 899
    .line 900
    const/4 v11, 0x2

    .line 901
    goto :goto_10

    .line 902
    :cond_21
    const/4 v11, 0x0

    .line 903
    :goto_10
    or-int/2addr v10, v11

    .line 904
    sput v10, LV90;->t:I

    .line 905
    .line 906
    const-string v10, "av_sync"

    .line 907
    .line 908
    invoke-interface {v13, v10, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 909
    .line 910
    .line 911
    move-result v10

    .line 912
    sput-boolean v10, LV90;->u:Z

    .line 913
    .line 914
    const-string v10, "fix_broken_audio"

    .line 915
    .line 916
    invoke-interface {v13, v10, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 917
    .line 918
    .line 919
    move-result v10

    .line 920
    sput-boolean v10, LV90;->v:Z

    .line 921
    .line 922
    const-string v10, "scroll_down_to_last_media"

    .line 923
    .line 924
    invoke-interface {v13, v10, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 925
    .line 926
    .line 927
    move-result v10

    .line 928
    sput-boolean v10, LV90;->r:Z

    .line 929
    .line 930
    const-string v10, "media_buttons"

    .line 931
    .line 932
    invoke-interface {v13, v10, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 933
    .line 934
    .line 935
    move-result v10

    .line 936
    sput-boolean v10, LV90;->k0:Z

    .line 937
    .line 938
    const-string v10, "prevnext_to_rewff"

    .line 939
    .line 940
    invoke-interface {v13, v10, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 941
    .line 942
    .line 943
    move-result v10

    .line 944
    sput-boolean v10, LV90;->l0:Z

    .line 945
    .line 946
    const-string v10, "honour_headset_hook_multi_press"

    .line 947
    .line 948
    invoke-interface {v13, v10, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 949
    .line 950
    .line 951
    move-result v10

    .line 952
    sput-boolean v10, LV90;->n0:Z

    .line 953
    .line 954
    const-string v10, "toggle_on_media_play_button"

    .line 955
    .line 956
    invoke-interface {v13, v10, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 957
    .line 958
    .line 959
    move-result v10

    .line 960
    sput-boolean v10, LV90;->m0:Z

    .line 961
    .line 962
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 963
    .line 964
    .line 965
    move-result-object v10

    .line 966
    new-instance v11, Landroid/content/ComponentName;

    .line 967
    .line 968
    const-string v14, "com.mxtech.videoplayer.ActivityScreen$WebDelegate"

    .line 969
    .line 970
    invoke-direct {v11, v10, v14}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 971
    .line 972
    .line 973
    sput-object v11, LV90;->O0:Landroid/content/ComponentName;

    .line 974
    .line 975
    new-instance v11, Landroid/content/ComponentName;

    .line 976
    .line 977
    const-string v14, "com.mxtech.videoplayer.ActivityScreen$WebAudioDelegate"

    .line 978
    .line 979
    invoke-direct {v11, v10, v14}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 980
    .line 981
    .line 982
    sput-object v11, LV90;->Q0:Landroid/content/ComponentName;

    .line 983
    .line 984
    new-instance v11, Landroid/content/ComponentName;

    .line 985
    .line 986
    const-string v14, "com.mxtech.videoplayer.ActivityScreen$LocalAudioDelegate"

    .line 987
    .line 988
    invoke-direct {v11, v10, v14}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 989
    .line 990
    .line 991
    sput-object v11, LV90;->P0:Landroid/content/ComponentName;

    .line 992
    .line 993
    const-string v10, "subtitle_hw_accel"

    .line 994
    .line 995
    invoke-interface {v13, v10, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 996
    .line 997
    .line 998
    move-result v10

    .line 999
    sput-boolean v10, LV90;->s:Z

    .line 1000
    .line 1001
    sget-object v10, LlV;->y:LlV;

    .line 1002
    .line 1003
    invoke-virtual {v10}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 1004
    .line 1005
    .line 1006
    move-result-object v10

    .line 1007
    sget-object v11, LV90;->P0:Landroid/content/ComponentName;

    .line 1008
    .line 1009
    invoke-virtual {v10, v11}, Landroid/content/pm/PackageManager;->getComponentEnabledSetting(Landroid/content/ComponentName;)I

    .line 1010
    .line 1011
    .line 1012
    move-result v10

    .line 1013
    if-ne v10, v4, :cond_22

    .line 1014
    .line 1015
    const/4 v10, 0x1

    .line 1016
    goto :goto_11

    .line 1017
    :cond_22
    const/4 v10, 0x0

    .line 1018
    :goto_11
    invoke-static {v10}, LV90;->Z(Z)V

    .line 1019
    .line 1020
    .line 1021
    const-string v10, "cache_thumbnail"

    .line 1022
    .line 1023
    invoke-interface {v13, v10, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 1024
    .line 1025
    .line 1026
    move-result v10

    .line 1027
    sput-boolean v10, LV90;->U0:Z

    .line 1028
    .line 1029
    sget-object v10, Landroid/os/Build;->DISPLAY:Ljava/lang/String;

    .line 1030
    .line 1031
    const-string v11, "Flyme"

    .line 1032
    .line 1033
    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 1034
    .line 1035
    .line 1036
    move-result v10

    .line 1037
    sput-boolean v10, LV90;->A0:Z

    .line 1038
    .line 1039
    sget v10, Lvs;->e:I

    .line 1040
    .line 1041
    mul-int/lit8 v10, v10, 0x2

    .line 1042
    .line 1043
    div-int/lit8 v10, v10, 0x5

    .line 1044
    .line 1045
    int-to-float v10, v10

    .line 1046
    sget v11, Lvs;->b:F

    .line 1047
    .line 1048
    div-float/2addr v10, v11

    .line 1049
    float-to-int v10, v10

    .line 1050
    const/16 v11, 0xa

    .line 1051
    .line 1052
    div-int/2addr v10, v11

    .line 1053
    mul-int/lit8 v10, v10, 0xa

    .line 1054
    .line 1055
    sput v10, LV90;->z:I

    .line 1056
    .line 1057
    invoke-static {}, LV90;->e0()V

    .line 1058
    .line 1059
    .line 1060
    const-string v10, "subtitle_scale"

    .line 1061
    .line 1062
    const/high16 v14, 0x3f800000    # 1.0f

    .line 1063
    .line 1064
    invoke-interface {v13, v10, v14}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    .line 1065
    .line 1066
    .line 1067
    move-result v10

    .line 1068
    sput v10, LV90;->w:F

    .line 1069
    .line 1070
    const-string v10, "screen_brightness_auto"

    .line 1071
    .line 1072
    invoke-interface {v13, v10, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 1073
    .line 1074
    .line 1075
    move-result v10

    .line 1076
    sput-boolean v10, LV90;->J:Z

    .line 1077
    .line 1078
    const-string v10, "screen_brightness"

    .line 1079
    .line 1080
    const/high16 v14, 0x3f000000    # 0.5f

    .line 1081
    .line 1082
    invoke-interface {v13, v10, v14}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    .line 1083
    .line 1084
    .line 1085
    move-result v10

    .line 1086
    sput v10, LV90;->K:F

    .line 1087
    .line 1088
    sget-object v10, LlV;->A:LM90;

    .line 1089
    .line 1090
    const-string v14, "volume_boost"

    .line 1091
    .line 1092
    const v15, 0x7f050009

    .line 1093
    .line 1094
    .line 1095
    invoke-virtual {v10, v15, v14}, LM90;->c(ILjava/lang/String;)Z

    .line 1096
    .line 1097
    .line 1098
    move-result v10

    .line 1099
    sput-boolean v10, LV90;->N:Z

    .line 1100
    .line 1101
    if-eqz v10, :cond_23

    .line 1102
    .line 1103
    const-string v10, "over_volume"

    .line 1104
    .line 1105
    invoke-interface {v13, v10, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    .line 1106
    .line 1107
    .line 1108
    move-result v10

    .line 1109
    sput v10, LV90;->O:I

    .line 1110
    .line 1111
    :cond_23
    invoke-static {}, LV90;->f0()V

    .line 1112
    .line 1113
    .line 1114
    sget-object v10, LlV;->A:LM90;

    .line 1115
    .line 1116
    iget-object v10, v10, LM90;->d:Landroid/content/SharedPreferences;

    .line 1117
    .line 1118
    const-string v14, "audio_delay"

    .line 1119
    .line 1120
    const/4 v15, 0x0

    .line 1121
    invoke-interface {v10, v14, v15}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    .line 1122
    .line 1123
    .line 1124
    move-result v10

    .line 1125
    const/high16 v14, 0x447a0000    # 1000.0f

    .line 1126
    .line 1127
    mul-float v10, v10, v14

    .line 1128
    .line 1129
    float-to-int v10, v10

    .line 1130
    sput v10, LV90;->P:I

    .line 1131
    .line 1132
    invoke-static {}, LV90;->a0()V

    .line 1133
    .line 1134
    .line 1135
    const-string v10, "prefer_audio_passthrough_mode"

    .line 1136
    .line 1137
    invoke-interface {v13, v10, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 1138
    .line 1139
    .line 1140
    move-result v10

    .line 1141
    sput-boolean v10, LV90;->R:Z

    .line 1142
    .line 1143
    invoke-static {}, LV90;->d0()V

    .line 1144
    .line 1145
    .line 1146
    const-string v10, "resume_only_first"

    .line 1147
    .line 1148
    invoke-interface {v13, v10, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 1149
    .line 1150
    .line 1151
    move-result v10

    .line 1152
    sput-boolean v10, LV90;->X:Z

    .line 1153
    .line 1154
    const-string v10, "shortcuts_enabled"

    .line 1155
    .line 1156
    invoke-interface {v13, v10, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 1157
    .line 1158
    .line 1159
    move-result v10

    .line 1160
    sput-boolean v10, LV90;->T:Z

    .line 1161
    .line 1162
    invoke-static {}, LV90;->C()I

    .line 1163
    .line 1164
    .line 1165
    move-result v10

    .line 1166
    sput v10, LV90;->e1:I

    .line 1167
    .line 1168
    const-string v10, "shortcut_pip_new"

    .line 1169
    .line 1170
    invoke-interface {v13, v10, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 1171
    .line 1172
    .line 1173
    move-result v10

    .line 1174
    sput-boolean v10, LV90;->f1:Z

    .line 1175
    .line 1176
    const-string v10, "shortcut_expand_new"

    .line 1177
    .line 1178
    invoke-interface {v13, v10, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 1179
    .line 1180
    .line 1181
    move-result v10

    .line 1182
    sput-boolean v10, LV90;->g1:Z

    .line 1183
    .line 1184
    const-string v10, "shortcut_sleep_timer_new"

    .line 1185
    .line 1186
    invoke-interface {v13, v10, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 1187
    .line 1188
    .line 1189
    move-result v10

    .line 1190
    sput-boolean v10, LV90;->h1:Z

    .line 1191
    .line 1192
    const-string v10, "shortcut_repeat_ab_new"

    .line 1193
    .line 1194
    invoke-interface {v13, v10, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 1195
    .line 1196
    .line 1197
    move-result v10

    .line 1198
    sput-boolean v10, LV90;->i1:Z

    .line 1199
    .line 1200
    const-string v10, "shortcut_night_mode_new"

    .line 1201
    .line 1202
    invoke-interface {v13, v10, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 1203
    .line 1204
    .line 1205
    move-result v10

    .line 1206
    sput-boolean v10, LV90;->j1:Z

    .line 1207
    .line 1208
    const-string v10, "shortcut_customize_item_new"

    .line 1209
    .line 1210
    invoke-interface {v13, v10, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 1211
    .line 1212
    .line 1213
    move-result v10

    .line 1214
    sput-boolean v10, LV90;->k1:Z

    .line 1215
    .line 1216
    const-string v10, "shortcut_screenshot_new"

    .line 1217
    .line 1218
    invoke-interface {v13, v10, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 1219
    .line 1220
    .line 1221
    move-result v10

    .line 1222
    sput-boolean v10, LV90;->l1:Z

    .line 1223
    .line 1224
    const-string v10, "video"

    .line 1225
    .line 1226
    invoke-interface {v13, v10, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 1227
    .line 1228
    .line 1229
    move-result v10

    .line 1230
    sput-boolean v10, LV90;->S:Z

    .line 1231
    .line 1232
    invoke-static {}, LV90;->P()Z

    .line 1233
    .line 1234
    .line 1235
    move-result v10

    .line 1236
    sput-boolean v10, LV90;->U:Z

    .line 1237
    .line 1238
    const-string v10, "quick_zoom"

    .line 1239
    .line 1240
    invoke-interface {v13, v10, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 1241
    .line 1242
    .line 1243
    move-result v10

    .line 1244
    sput-boolean v10, LV90;->V:Z

    .line 1245
    .line 1246
    sget-boolean v10, Lvs;->g:Z

    .line 1247
    .line 1248
    if-eqz v10, :cond_24

    .line 1249
    .line 1250
    sput v11, LV90;->W:I

    .line 1251
    .line 1252
    goto :goto_12

    .line 1253
    :cond_24
    const-string v10, "screen_orientation"

    .line 1254
    .line 1255
    const v14, 0x1869f

    .line 1256
    .line 1257
    .line 1258
    invoke-interface {v13, v10, v14}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    .line 1259
    .line 1260
    .line 1261
    move-result v10

    .line 1262
    sput v10, LV90;->W:I

    .line 1263
    .line 1264
    :goto_12
    const-string v10, "subtitle_auto_display"

    .line 1265
    .line 1266
    invoke-interface {v13, v10, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 1267
    .line 1268
    .line 1269
    move-result v10

    .line 1270
    sput-boolean v10, LV90;->p:Z

    .line 1271
    .line 1272
    sget-object v10, LlV;->A:LM90;

    .line 1273
    .line 1274
    iget-object v10, v10, LM90;->d:Landroid/content/SharedPreferences;

    .line 1275
    .line 1276
    const-string v14, "force_ltr"

    .line 1277
    .line 1278
    invoke-interface {v10, v14, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 1279
    .line 1280
    .line 1281
    move-result v10

    .line 1282
    sput-boolean v10, LV90;->y:Z

    .line 1283
    .line 1284
    const-string v10, "subtitle_text_color"

    .line 1285
    .line 1286
    invoke-interface {v13, v10, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    .line 1287
    .line 1288
    .line 1289
    move-result v2

    .line 1290
    sput v2, LV90;->C:I

    .line 1291
    .line 1292
    const-string v2, "subtitle_text_background_color_enabled"

    .line 1293
    .line 1294
    invoke-interface {v13, v2, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 1295
    .line 1296
    .line 1297
    move-result v2

    .line 1298
    sput-boolean v2, LV90;->D:Z

    .line 1299
    .line 1300
    const-string v2, "subtitle_text_background_color"

    .line 1301
    .line 1302
    const/high16 v10, -0x1000000

    .line 1303
    .line 1304
    invoke-interface {v13, v2, v10}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    .line 1305
    .line 1306
    .line 1307
    move-result v2

    .line 1308
    sput v2, LV90;->E:I

    .line 1309
    .line 1310
    const-string v2, "subtitle_border_color"

    .line 1311
    .line 1312
    invoke-interface {v13, v2, v10}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    .line 1313
    .line 1314
    .line 1315
    move-result v2

    .line 1316
    sput v2, LV90;->F:I

    .line 1317
    .line 1318
    const-string v2, "subtitle_typeface_name"

    .line 1319
    .line 1320
    invoke-interface {v13, v2, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 1321
    .line 1322
    .line 1323
    move-result-object v2

    .line 1324
    sput-object v2, LV90;->A:Ljava/lang/String;

    .line 1325
    .line 1326
    const-string v2, "subtitle_typeface_style"

    .line 1327
    .line 1328
    invoke-interface {v13, v2, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    .line 1329
    .line 1330
    .line 1331
    move-result v2

    .line 1332
    sput v2, LV90;->B:I

    .line 1333
    .line 1334
    const-string v2, "subtitle_alignment"

    .line 1335
    .line 1336
    invoke-interface {v13, v2, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    .line 1337
    .line 1338
    .line 1339
    move-result v2

    .line 1340
    sput v2, LV90;->G:I

    .line 1341
    .line 1342
    const-string v2, "subtitle_bkcolor"

    .line 1343
    .line 1344
    invoke-interface {v13, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    .line 1345
    .line 1346
    .line 1347
    move-result v10

    .line 1348
    if-eqz v10, :cond_25

    .line 1349
    .line 1350
    invoke-interface {v13, v2, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    .line 1351
    .line 1352
    .line 1353
    move-result v2

    .line 1354
    sput v2, LV90;->I:I

    .line 1355
    .line 1356
    goto :goto_13

    .line 1357
    :cond_25
    const v2, 0x7f0604b0

    .line 1358
    .line 1359
    .line 1360
    move-object/from16 v10, v16

    .line 1361
    .line 1362
    invoke-virtual {v10, v2}, Landroid/content/res/Resources;->getColor(I)I

    .line 1363
    .line 1364
    .line 1365
    move-result v2

    .line 1366
    sput v2, LV90;->I:I

    .line 1367
    .line 1368
    :goto_13
    sget v2, LV90;->I:I

    .line 1369
    .line 1370
    invoke-static {v2}, Landroid/graphics/Color;->alpha(I)I

    .line 1371
    .line 1372
    .line 1373
    move-result v2

    .line 1374
    if-eqz v2, :cond_26

    .line 1375
    .line 1376
    const-string v2, "subtitle_bkcolor_enabled"

    .line 1377
    .line 1378
    invoke-interface {v13, v2, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 1379
    .line 1380
    .line 1381
    move-result v2

    .line 1382
    if-eqz v2, :cond_26

    .line 1383
    .line 1384
    const/4 v2, 0x1

    .line 1385
    goto :goto_14

    .line 1386
    :cond_26
    const/4 v2, 0x0

    .line 1387
    :goto_14
    sput-boolean v2, LV90;->H:Z

    .line 1388
    .line 1389
    sget-object v2, LlV;->A:LM90;

    .line 1390
    .line 1391
    iget-object v2, v2, LM90;->d:Landroid/content/SharedPreferences;

    .line 1392
    .line 1393
    const-string v10, "subtitle_bottom_padding.2"

    .line 1394
    .line 1395
    invoke-interface {v2, v10}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    .line 1396
    .line 1397
    .line 1398
    move-result v2

    .line 1399
    const v14, 0x7f0b0011

    .line 1400
    .line 1401
    .line 1402
    if-eqz v2, :cond_27

    .line 1403
    .line 1404
    sget-object v2, LlV;->A:LM90;

    .line 1405
    .line 1406
    iget-object v2, v2, LM90;->d:Landroid/content/SharedPreferences;

    .line 1407
    .line 1408
    invoke-interface {v2, v10, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    .line 1409
    .line 1410
    .line 1411
    move-result v2

    .line 1412
    goto :goto_15

    .line 1413
    :cond_27
    sget-object v2, LlV;->y:LlV;

    .line 1414
    .line 1415
    invoke-virtual {v2}, LlV;->getResources()Landroid/content/res/Resources;

    .line 1416
    .line 1417
    .line 1418
    move-result-object v2

    .line 1419
    invoke-virtual {v2, v14}, Landroid/content/res/Resources;->getInteger(I)I

    .line 1420
    .line 1421
    .line 1422
    move-result v2

    .line 1423
    :goto_15
    sget v10, LV90;->z:I

    .line 1424
    .line 1425
    if-le v2, v10, :cond_28

    .line 1426
    .line 1427
    move v2, v10

    .line 1428
    :cond_28
    sput v2, LV90;->d0:I

    .line 1429
    .line 1430
    sget-object v2, LlV;->y:LlV;

    .line 1431
    .line 1432
    invoke-virtual {v2}, LlV;->getResources()Landroid/content/res/Resources;

    .line 1433
    .line 1434
    .line 1435
    move-result-object v2

    .line 1436
    invoke-virtual {v2, v14}, Landroid/content/res/Resources;->getInteger(I)I

    .line 1437
    .line 1438
    .line 1439
    move-result v2

    .line 1440
    sget v10, LV90;->z:I

    .line 1441
    .line 1442
    if-le v2, v10, :cond_29

    .line 1443
    .line 1444
    move v2, v10

    .line 1445
    :cond_29
    sput v2, LV90;->c0:I

    .line 1446
    .line 1447
    const-string v2, "elapsed_time_show_always"

    .line 1448
    .line 1449
    invoke-interface {v13, v2, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 1450
    .line 1451
    .line 1452
    move-result v2

    .line 1453
    sput-boolean v2, LV90;->e0:Z

    .line 1454
    .line 1455
    sget v2, Lvs;->e:I

    .line 1456
    .line 1457
    mul-int/lit8 v2, v2, 0x2

    .line 1458
    .line 1459
    div-int/lit8 v2, v2, 0x5

    .line 1460
    .line 1461
    int-to-float v2, v2

    .line 1462
    sget v10, Lvs;->b:F

    .line 1463
    .line 1464
    div-float/2addr v2, v10

    .line 1465
    float-to-int v2, v2

    .line 1466
    div-int/2addr v2, v11

    .line 1467
    mul-int/lit8 v2, v2, 0xa

    .line 1468
    .line 1469
    sput v2, LV90;->g0:I

    .line 1470
    .line 1471
    sget-object v2, LlV;->A:LM90;

    .line 1472
    .line 1473
    iget-object v2, v2, LM90;->d:Landroid/content/SharedPreferences;

    .line 1474
    .line 1475
    const-string v10, "corner_offset"

    .line 1476
    .line 1477
    invoke-interface {v2, v10}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    .line 1478
    .line 1479
    .line 1480
    move-result v2

    .line 1481
    if-eqz v2, :cond_2a

    .line 1482
    .line 1483
    sget-object v2, LlV;->A:LM90;

    .line 1484
    .line 1485
    iget-object v2, v2, LM90;->d:Landroid/content/SharedPreferences;

    .line 1486
    .line 1487
    invoke-interface {v2, v10, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    .line 1488
    .line 1489
    .line 1490
    move-result v2

    .line 1491
    goto :goto_16

    .line 1492
    :cond_2a
    const/4 v2, 0x0

    .line 1493
    :goto_16
    sget v10, LV90;->g0:I

    .line 1494
    .line 1495
    if-le v2, v10, :cond_2b

    .line 1496
    .line 1497
    move v2, v10

    .line 1498
    :cond_2b
    sput v2, LV90;->f0:I

    .line 1499
    .line 1500
    const-string v2, "default_swaudio"

    .line 1501
    .line 1502
    invoke-interface {v13, v2, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 1503
    .line 1504
    .line 1505
    move-result v2

    .line 1506
    sput-boolean v2, LV90;->h0:Z

    .line 1507
    .line 1508
    const-string v2, "swaudio_local"

    .line 1509
    .line 1510
    invoke-interface {v13, v2, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 1511
    .line 1512
    .line 1513
    move-result v2

    .line 1514
    sput-boolean v2, LV90;->i0:Z

    .line 1515
    .line 1516
    const-string v2, "swaudio_net"

    .line 1517
    .line 1518
    invoke-interface {v13, v2, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 1519
    .line 1520
    .line 1521
    move-result v2

    .line 1522
    sput-boolean v2, LV90;->j0:Z

    .line 1523
    .line 1524
    const-string v2, "subtitle_charset"

    .line 1525
    .line 1526
    invoke-interface {v13, v2, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 1527
    .line 1528
    .line 1529
    move-result-object v2

    .line 1530
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    .line 1531
    .line 1532
    .line 1533
    move-result v6

    .line 1534
    if-lez v6, :cond_2c

    .line 1535
    .line 1536
    sput-object v2, LV90;->o0:Ljava/lang/String;

    .line 1537
    .line 1538
    goto :goto_17

    .line 1539
    :cond_2c
    sput-object v8, LV90;->o0:Ljava/lang/String;

    .line 1540
    .line 1541
    :goto_17
    sget-object v2, LlV;->A:LM90;

    .line 1542
    .line 1543
    iget-object v2, v2, LM90;->d:Landroid/content/SharedPreferences;

    .line 1544
    .line 1545
    const-string v6, "improve_stroke_rendering"

    .line 1546
    .line 1547
    invoke-interface {v2, v6, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 1548
    .line 1549
    .line 1550
    move-result v2

    .line 1551
    sput-boolean v2, LV90;->p0:Z

    .line 1552
    .line 1553
    sget-object v2, LlV;->A:LM90;

    .line 1554
    .line 1555
    iget-object v2, v2, LM90;->d:Landroid/content/SharedPreferences;

    .line 1556
    .line 1557
    const-string v6, "improve_ssa_rendering"

    .line 1558
    .line 1559
    invoke-interface {v2, v6, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 1560
    .line 1561
    .line 1562
    move-result v2

    .line 1563
    sput-boolean v2, LV90;->q0:Z

    .line 1564
    .line 1565
    sget-object v2, LlV;->A:LM90;

    .line 1566
    .line 1567
    iget-object v2, v2, LM90;->d:Landroid/content/SharedPreferences;

    .line 1568
    .line 1569
    const-string v6, "improve_ssa_shaping"

    .line 1570
    .line 1571
    invoke-interface {v2, v6, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 1572
    .line 1573
    .line 1574
    move-result v2

    .line 1575
    sput-boolean v2, LV90;->r0:Z

    .line 1576
    .line 1577
    invoke-static {}, LV90;->B()Z

    .line 1578
    .line 1579
    .line 1580
    move-result v2

    .line 1581
    sput-boolean v2, LV90;->s0:Z

    .line 1582
    .line 1583
    const-string v2, "seek_previews_net.2"

    .line 1584
    .line 1585
    invoke-interface {v13, v2, v12}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    .line 1586
    .line 1587
    .line 1588
    move-result v2

    .line 1589
    sput v2, LV90;->t0:I

    .line 1590
    .line 1591
    invoke-static {}, LV90;->p()Z

    .line 1592
    .line 1593
    .line 1594
    move-result v2

    .line 1595
    sput-boolean v2, LV90;->B0:Z

    .line 1596
    .line 1597
    const-string v2, "video_scan_roots.version"

    .line 1598
    .line 1599
    invoke-interface {v13, v2, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    .line 1600
    .line 1601
    .line 1602
    move-result v6

    .line 1603
    sget v10, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 1604
    .line 1605
    if-eq v6, v10, :cond_2d

    .line 1606
    .line 1607
    invoke-interface {v13}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 1608
    .line 1609
    .line 1610
    move-result-object v6

    .line 1611
    const-string v14, "video_scan_roots.2"

    .line 1612
    .line 1613
    invoke-interface {v6, v14}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 1614
    .line 1615
    .line 1616
    invoke-interface {v6, v2, v10}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 1617
    .line 1618
    .line 1619
    invoke-interface {v6}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1620
    .line 1621
    .line 1622
    :cond_2d
    const-string v2, "respect_nomedia"

    .line 1623
    .line 1624
    invoke-interface {v13, v2, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 1625
    .line 1626
    .line 1627
    move-result v2

    .line 1628
    sput-boolean v2, LV90;->v0:Z

    .line 1629
    .line 1630
    const-string v2, "show_hidden"

    .line 1631
    .line 1632
    invoke-interface {v13, v2, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 1633
    .line 1634
    .line 1635
    move-result v2

    .line 1636
    sput-boolean v2, LV90;->w0:Z

    .line 1637
    .line 1638
    const-string v2, "playback_touch_action"

    .line 1639
    .line 1640
    invoke-interface {v13, v2, v12}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    .line 1641
    .line 1642
    .line 1643
    move-result v2

    .line 1644
    sput v2, LV90;->Z:I

    .line 1645
    .line 1646
    const-string v2, "playback_key_updown_action"

    .line 1647
    .line 1648
    invoke-interface {v13, v2, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    .line 1649
    .line 1650
    .line 1651
    move-result v2

    .line 1652
    sput v2, LV90;->a0:I

    .line 1653
    .line 1654
    const-string v2, "playback_wheel_action"

    .line 1655
    .line 1656
    invoke-interface {v13, v2, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    .line 1657
    .line 1658
    .line 1659
    move-result v2

    .line 1660
    sput v2, LV90;->b0:I

    .line 1661
    .line 1662
    const-string v2, "remember_selections"

    .line 1663
    .line 1664
    invoke-interface {v13, v2, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 1665
    .line 1666
    .line 1667
    move-result v2

    .line 1668
    sput-boolean v2, LV90;->Y:Z

    .line 1669
    .line 1670
    invoke-static {}, LV90;->V()V

    .line 1671
    .line 1672
    .line 1673
    const-string v2, "interface_auto_hide"

    .line 1674
    .line 1675
    invoke-interface {v13, v2, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 1676
    .line 1677
    .line 1678
    move-result v2

    .line 1679
    sput-boolean v2, LV90;->A1:Z

    .line 1680
    .line 1681
    const-string v2, "interface_auto_hide_delay"

    .line 1682
    .line 1683
    const/16 v6, 0x7d0

    .line 1684
    .line 1685
    invoke-interface {v13, v2, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    .line 1686
    .line 1687
    .line 1688
    move-result v2

    .line 1689
    sput v2, LV90;->B1:I

    .line 1690
    .line 1691
    invoke-static {}, LV90;->D()Z

    .line 1692
    .line 1693
    .line 1694
    move-result v2

    .line 1695
    sput-boolean v2, LV90;->C0:Z

    .line 1696
    .line 1697
    sget-object v2, LlV;->A:LM90;

    .line 1698
    .line 1699
    iget-object v2, v2, LM90;->d:Landroid/content/SharedPreferences;

    .line 1700
    .line 1701
    const-string v6, "navi_move_interval"

    .line 1702
    .line 1703
    invoke-interface {v2, v6, v11}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    .line 1704
    .line 1705
    .line 1706
    move-result v2

    .line 1707
    mul-int/lit16 v2, v2, 0x3e8

    .line 1708
    .line 1709
    sput v2, LV90;->D0:I

    .line 1710
    .line 1711
    const-string v2, "plugin_whats_app_downloader"

    .line 1712
    .line 1713
    invoke-interface {v13, v2, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 1714
    .line 1715
    .line 1716
    move-result v2

    .line 1717
    sput-boolean v2, LV90;->X0:Z

    .line 1718
    .line 1719
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    .line 1720
    .line 1721
    .line 1722
    move-result-object v2

    .line 1723
    sput-object v2, LV90;->D1:Ljava/util/Locale;

    .line 1724
    .line 1725
    sget-object v2, LlV;->A:LM90;

    .line 1726
    .line 1727
    iget-object v2, v2, LM90;->d:Landroid/content/SharedPreferences;

    .line 1728
    .line 1729
    invoke-interface {v2, v7, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 1730
    .line 1731
    .line 1732
    move-result v2

    .line 1733
    const-string v6, "omxdecoder_net"

    .line 1734
    .line 1735
    const-string v10, "omxdecoder_local"

    .line 1736
    .line 1737
    if-nez v2, :cond_2e

    .line 1738
    .line 1739
    sget-object v2, LlV;->A:LM90;

    .line 1740
    .line 1741
    iget-object v2, v2, LM90;->d:Landroid/content/SharedPreferences;

    .line 1742
    .line 1743
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 1744
    .line 1745
    .line 1746
    move-result-object v2

    .line 1747
    invoke-interface {v2, v10}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 1748
    .line 1749
    .line 1750
    invoke-interface {v2, v6}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 1751
    .line 1752
    .line 1753
    invoke-interface {v2, v7}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 1754
    .line 1755
    .line 1756
    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1757
    .line 1758
    .line 1759
    :cond_2e
    sget v2, Lm30;->b:I

    .line 1760
    .line 1761
    const/16 v7, 0x2742

    .line 1762
    .line 1763
    if-ne v2, v7, :cond_2f

    .line 1764
    .line 1765
    sget-object v2, LlV;->A:LM90;

    .line 1766
    .line 1767
    iget-object v2, v2, LM90;->d:Landroid/content/SharedPreferences;

    .line 1768
    .line 1769
    const-string v7, "omxdecoder.patch.motolora.5"

    .line 1770
    .line 1771
    invoke-interface {v2, v7, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 1772
    .line 1773
    .line 1774
    move-result v2

    .line 1775
    if-nez v2, :cond_2f

    .line 1776
    .line 1777
    sget-object v2, LlV;->A:LM90;

    .line 1778
    .line 1779
    iget-object v2, v2, LM90;->d:Landroid/content/SharedPreferences;

    .line 1780
    .line 1781
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 1782
    .line 1783
    .line 1784
    move-result-object v2

    .line 1785
    invoke-interface {v2, v7, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 1786
    .line 1787
    .line 1788
    invoke-interface {v2, v10, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 1789
    .line 1790
    .line 1791
    invoke-interface {v2, v6, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 1792
    .line 1793
    .line 1794
    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1795
    .line 1796
    .line 1797
    :cond_2f
    const-string v2, "audio_effects_enabled"

    .line 1798
    .line 1799
    invoke-interface {v13, v2, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 1800
    .line 1801
    .line 1802
    move-result v2

    .line 1803
    sput-boolean v2, LV90;->Y0:Z

    .line 1804
    .line 1805
    const-string v2, "equalizer_settings"

    .line 1806
    .line 1807
    invoke-interface {v13, v2, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 1808
    .line 1809
    .line 1810
    move-result-object v2

    .line 1811
    sput-object v2, LV90;->Z0:Ljava/lang/String;

    .line 1812
    .line 1813
    const-string v2, "custom_equalizer_settings"

    .line 1814
    .line 1815
    invoke-interface {v13, v2, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 1816
    .line 1817
    .line 1818
    move-result-object v2

    .line 1819
    sput-object v2, LV90;->a1:Ljava/lang/String;

    .line 1820
    .line 1821
    const-string v2, "presetreverb_settings"

    .line 1822
    .line 1823
    invoke-interface {v13, v2, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 1824
    .line 1825
    .line 1826
    move-result-object v2

    .line 1827
    sput-object v2, LV90;->b1:Ljava/lang/String;

    .line 1828
    .line 1829
    const-string v2, "bassboost_settings"

    .line 1830
    .line 1831
    invoke-interface {v13, v2, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 1832
    .line 1833
    .line 1834
    move-result-object v2

    .line 1835
    sput-object v2, LV90;->c1:Ljava/lang/String;

    .line 1836
    .line 1837
    const-string v2, "virtualizer_settings"

    .line 1838
    .line 1839
    invoke-interface {v13, v2, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 1840
    .line 1841
    .line 1842
    move-result-object v2

    .line 1843
    sput-object v2, LV90;->d1:Ljava/lang/String;

    .line 1844
    .line 1845
    const-string v2, "player_fast_speed"

    .line 1846
    .line 1847
    const/high16 v6, 0x40000000    # 2.0f

    .line 1848
    .line 1849
    invoke-interface {v13, v2, v6}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    .line 1850
    .line 1851
    .line 1852
    move-result v2

    .line 1853
    sput v2, LV90;->n1:F

    .line 1854
    .line 1855
    sget-object v2, LlV;->A:LM90;

    .line 1856
    .line 1857
    iget-object v2, v2, LM90;->d:Landroid/content/SharedPreferences;

    .line 1858
    .line 1859
    const-string v6, "private.list.sorts"

    .line 1860
    .line 1861
    const-wide/16 v7, 0x0

    .line 1862
    .line 1863
    invoke-interface {v2, v6, v7, v8}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    .line 1864
    .line 1865
    .line 1866
    move-result-wide v10

    .line 1867
    cmp-long v2, v10, v7

    .line 1868
    .line 1869
    if-eqz v2, :cond_33

    .line 1870
    .line 1871
    const/4 v2, 0x0

    .line 1872
    :goto_18
    if-ge v2, v3, :cond_31

    .line 1873
    .line 1874
    mul-int/lit8 v6, v2, 0x8

    .line 1875
    .line 1876
    shr-long v14, v10, v6

    .line 1877
    .line 1878
    cmp-long v6, v14, v7

    .line 1879
    .line 1880
    if-nez v6, :cond_30

    .line 1881
    .line 1882
    goto :goto_19

    .line 1883
    :cond_30
    add-int/2addr v2, v4

    .line 1884
    goto :goto_18

    .line 1885
    :cond_31
    :goto_19
    new-array v6, v2, [I

    .line 1886
    .line 1887
    sput-object v6, LV90;->c:[I

    .line 1888
    .line 1889
    const/4 v6, 0x0

    .line 1890
    :goto_1a
    if-ge v6, v2, :cond_34

    .line 1891
    .line 1892
    mul-int/lit8 v7, v6, 0x8

    .line 1893
    .line 1894
    shr-long v7, v10, v7

    .line 1895
    .line 1896
    and-long v7, v7, v19

    .line 1897
    .line 1898
    long-to-int v8, v7

    .line 1899
    and-int/lit16 v7, v8, 0x80

    .line 1900
    .line 1901
    if-eqz v7, :cond_32

    .line 1902
    .line 1903
    and-int/lit16 v7, v8, -0x81

    .line 1904
    .line 1905
    neg-int v8, v7

    .line 1906
    :cond_32
    sget-object v7, LV90;->c:[I

    .line 1907
    .line 1908
    aput v8, v7, v6

    .line 1909
    .line 1910
    add-int/2addr v6, v4

    .line 1911
    goto :goto_1a

    .line 1912
    :cond_33
    invoke-static {v9}, LV90;->Q(I)[I

    .line 1913
    .line 1914
    .line 1915
    move-result-object v2

    .line 1916
    sput-object v2, LV90;->c:[I

    .line 1917
    .line 1918
    :cond_34
    const-string v2, "private_list_is_grid"

    .line 1919
    .line 1920
    invoke-interface {v13, v2, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 1921
    .line 1922
    .line 1923
    move-result v2

    .line 1924
    sput-boolean v2, LV90;->o1:Z

    .line 1925
    .line 1926
    sput-boolean v4, LV90;->m1:Z

    .line 1927
    .line 1928
    sget-object v2, LV90;->r1:LV90$a;

    .line 1929
    .line 1930
    invoke-virtual {v0, v2}, LM90;->d(LM90$a;)V

    .line 1931
    .line 1932
    .line 1933
    const-string v0, "rfqf54xx5vosw9j"

    .line 1934
    .line 1935
    sput-object v0, LfN0;->t:Ljava/lang/String;

    .line 1936
    .line 1937
    const v0, 0x7f110003

    .line 1938
    .line 1939
    .line 1940
    sput v0, LfN0;->x:I

    .line 1941
    .line 1942
    sget-object v0, Lrh0;->n:Lrh0;

    .line 1943
    .line 1944
    invoke-virtual {v1, v0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 1945
    .line 1946
    .line 1947
    :cond_35
    return-void

    .line 1948
    nop

    .line 1949
    :pswitch_data_0
    .packed-switch 0x71
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final m(Landroid/app/Activity;)Z
    .locals 0

    .line 1
    invoke-super {p0, p1}, Lcom/mxtech/videoplayer/e;->m(Landroid/app/Activity;)Z

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    if-nez p1, :cond_0

    .line 6
    .line 7
    const/4 p1, 0x0

    .line 8
    return p1

    .line 9
    :cond_0
    invoke-static {p0}, LgR;->a(Landroid/content/ContextWrapper;)V

    .line 10
    .line 11
    .line 12
    const/4 p1, 0x1

    .line 13
    return p1
.end method

.method public final n()V
    .locals 3

    .line 1
    invoke-static {}, LAN;->o()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_1

    .line 6
    .line 7
    invoke-virtual {p0}, LlV;->getResources()Landroid/content/res/Resources;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    const v1, 0x7f1204ec

    .line 12
    .line 13
    .line 14
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    sget-object v0, Lay0;->a:Ljava/lang/String;

    .line 18
    .line 19
    new-instance v0, Lay0$i;

    .line 20
    .line 21
    invoke-direct {v0, p0}, Lay0$i;-><init>(Lcom/mxtech/videoplayer/pro/App;)V

    .line 22
    .line 23
    .line 24
    sput-object v0, Lay0;->f:Lay0$i;

    .line 25
    .line 26
    new-instance v0, Lay0$h;

    .line 27
    .line 28
    invoke-direct {v0, p0}, Lay0$h;-><init>(Lcom/mxtech/videoplayer/pro/App;)V

    .line 29
    .line 30
    .line 31
    sget-object v1, Lfy0;->d:Lfy0$e;

    .line 32
    .line 33
    if-nez v1, :cond_0

    .line 34
    .line 35
    new-instance v1, Lfy0$e;

    .line 36
    .line 37
    sget-object v2, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    .line 38
    .line 39
    invoke-direct {v1, v2}, Lfy0$e;-><init>(Ljava/util/concurrent/Executor;)V

    .line 40
    .line 41
    .line 42
    sput-object v1, Lfy0;->d:Lfy0$e;

    .line 43
    .line 44
    :cond_0
    sput-object v0, Lfy0;->f:Lsa0;

    .line 45
    .line 46
    sget-object v0, Lay0;->b:Lay0$a;

    .line 47
    .line 48
    new-instance v1, Lby0;

    .line 49
    .line 50
    invoke-direct {v1, p0}, Lby0;-><init>(Lcom/mxtech/videoplayer/pro/App;)V

    .line 51
    .line 52
    .line 53
    const-string v2, "appOpened"

    .line 54
    .line 55
    invoke-static {v2, v0, v1}, Lfy0;->f(Ljava/lang/String;Ley0;Lta0;)V

    .line 56
    .line 57
    .line 58
    new-instance v0, Lcy0;

    .line 59
    .line 60
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 61
    .line 62
    .line 63
    invoke-virtual {p0, v0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 64
    .line 65
    .line 66
    :cond_1
    const-string v0, "https://androidapi.mxplay.com/v3/country/block"

    .line 67
    .line 68
    sput-object v0, LFV;->e:Ljava/lang/String;

    .line 69
    .line 70
    invoke-super {p0}, Lcom/mxtech/videoplayer/e;->n()V

    .line 71
    .line 72
    .line 73
    return-void
.end method

.method public final onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    .line 1
    invoke-super {p0, p1, p2}, LlV;->onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V

    .line 2
    .line 3
    .line 4
    instance-of p2, p1, Lcom/mxtech/videoplayer/pro/ActivityMessenger;

    .line 5
    .line 6
    if-eqz p2, :cond_0

    .line 7
    .line 8
    return-void

    .line 9
    :cond_0
    invoke-virtual {p0, p1}, Lcom/mxtech/videoplayer/pro/App;->m(Landroid/app/Activity;)Z

    .line 10
    .line 11
    .line 12
    return-void
.end method

.method public final onActivityResumed(Landroid/app/Activity;)V
    .locals 5

    .line 1
    invoke-super {p0, p1}, LlV;->onActivityResumed(Landroid/app/Activity;)V

    .line 2
    .line 3
    .line 4
    sget-boolean v0, Lif;->P:Z

    .line 5
    .line 6
    if-nez v0, :cond_2

    .line 7
    .line 8
    sget-wide v0, Lif;->O:J

    .line 9
    .line 10
    const-wide/16 v2, 0x0

    .line 11
    .line 12
    cmp-long v4, v0, v2

    .line 13
    .line 14
    if-lez v4, :cond_0

    .line 15
    .line 16
    goto :goto_0

    .line 17
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 18
    .line 19
    .line 20
    move-result-object p1

    .line 21
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object p1

    .line 25
    const-string v0, "WelcomeMX"

    .line 26
    .line 27
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 28
    .line 29
    .line 30
    move-result p1

    .line 31
    if-eqz p1, :cond_1

    .line 32
    .line 33
    goto :goto_0

    .line 34
    :cond_1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 35
    .line 36
    .line 37
    move-result-wide v0

    .line 38
    sget-wide v2, Lif;->N:J

    .line 39
    .line 40
    sub-long/2addr v0, v2

    .line 41
    sput-wide v0, Lif;->O:J

    .line 42
    .line 43
    :cond_2
    :goto_0
    return-void
.end method

.method public final onActivityStarted(Landroid/app/Activity;)V
    .locals 5

    .line 1
    invoke-super {p0, p1}, Lcom/mxtech/videoplayer/e;->onActivityStarted(Landroid/app/Activity;)V

    .line 2
    .line 3
    .line 4
    sget-boolean v0, Lcom/mxtech/videoplayer/e;->M:Z

    .line 5
    .line 6
    const/4 v1, 0x1

    .line 7
    if-eqz v0, :cond_4

    .line 8
    .line 9
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 18
    .line 19
    .line 20
    move-result v2

    .line 21
    const/4 v3, 0x0

    .line 22
    if-eqz v2, :cond_0

    .line 23
    .line 24
    goto :goto_0

    .line 25
    :cond_0
    iget-object v2, p0, Lcom/mxtech/videoplayer/e;->G:Ljava/util/HashSet;

    .line 26
    .line 27
    if-nez v2, :cond_1

    .line 28
    .line 29
    new-instance v2, Ljava/util/HashSet;

    .line 30
    .line 31
    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 32
    .line 33
    .line 34
    iput-object v2, p0, Lcom/mxtech/videoplayer/e;->G:Ljava/util/HashSet;

    .line 35
    .line 36
    const-string v4, "PrivateFolderActivity"

    .line 37
    .line 38
    invoke-virtual {v2, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 39
    .line 40
    .line 41
    iget-object v2, p0, Lcom/mxtech/videoplayer/e;->G:Ljava/util/HashSet;

    .line 42
    .line 43
    const-string v4, "PrivateVerifyActivity"

    .line 44
    .line 45
    invoke-virtual {v2, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 46
    .line 47
    .line 48
    iget-object v2, p0, Lcom/mxtech/videoplayer/e;->G:Ljava/util/HashSet;

    .line 49
    .line 50
    const-string v4, "ActivityAbout"

    .line 51
    .line 52
    invoke-virtual {v2, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 53
    .line 54
    .line 55
    iget-object v2, p0, Lcom/mxtech/videoplayer/e;->G:Ljava/util/HashSet;

    .line 56
    .line 57
    const-string v4, "ActivityPreferences"

    .line 58
    .line 59
    invoke-virtual {v2, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 60
    .line 61
    .line 62
    iget-object v2, p0, Lcom/mxtech/videoplayer/e;->G:Ljava/util/HashSet;

    .line 63
    .line 64
    const-class v4, Lcom/mxtech/videoplayer/ActivityScreen;

    .line 65
    .line 66
    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 67
    .line 68
    .line 69
    move-result-object v4

    .line 70
    invoke-virtual {v2, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 71
    .line 72
    .line 73
    :cond_1
    iget-object v2, p0, Lcom/mxtech/videoplayer/e;->G:Ljava/util/HashSet;

    .line 74
    .line 75
    invoke-virtual {v2}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    .line 76
    .line 77
    .line 78
    move-result-object v2

    .line 79
    :cond_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 80
    .line 81
    .line 82
    move-result v4

    .line 83
    if-eqz v4, :cond_3

    .line 84
    .line 85
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 86
    .line 87
    .line 88
    move-result-object v4

    .line 89
    check-cast v4, Ljava/lang/String;

    .line 90
    .line 91
    invoke-virtual {v0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 92
    .line 93
    .line 94
    move-result v4

    .line 95
    if-eqz v4, :cond_2

    .line 96
    .line 97
    const/4 v3, 0x1

    .line 98
    :cond_3
    :goto_0
    sput-boolean v3, Lcom/mxtech/videoplayer/e;->M:Z

    .line 99
    .line 100
    :cond_4
    iget v0, p0, Lcom/mxtech/videoplayer/e;->H:I

    .line 101
    .line 102
    if-ne v0, v1, :cond_5

    .line 103
    .line 104
    invoke-static {}, Lp3;->b()Z

    .line 105
    .line 106
    .line 107
    move-result v0

    .line 108
    if-nez v0, :cond_5

    .line 109
    .line 110
    instance-of v0, p1, Lcom/mxtech/videoplayer/pro/ActivityMediaList;

    .line 111
    .line 112
    if-nez v0, :cond_5

    .line 113
    .line 114
    instance-of v0, p1, Lcom/mxtech/videoplayer/ActivityScreen;

    .line 115
    .line 116
    if-nez v0, :cond_5

    .line 117
    .line 118
    new-instance v0, Landroid/content/Intent;

    .line 119
    .line 120
    const-class v1, Lcom/mxtech/videoplayer/pro/ActivityWelcomeMX;

    .line 121
    .line 122
    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 123
    .line 124
    .line 125
    const v1, 0x10008000

    .line 126
    .line 127
    .line 128
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 129
    .line 130
    .line 131
    invoke-virtual {p1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 132
    .line 133
    .line 134
    :cond_5
    return-void
.end method

.method public final onActivityStopped(Landroid/app/Activity;)V
    .locals 0

    .line 1
    invoke-super {p0, p1}, Lcom/mxtech/videoplayer/e;->onActivityStopped(Landroid/app/Activity;)V

    .line 2
    .line 3
    .line 4
    iget p1, p0, Lcom/mxtech/videoplayer/e;->H:I

    .line 5
    .line 6
    if-nez p1, :cond_0

    .line 7
    .line 8
    const/4 p1, 0x0

    .line 9
    sput-boolean p1, Lcom/mxtech/videoplayer/e;->M:Z

    .line 10
    .line 11
    :cond_0
    return-void
.end method

.method public final t()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "+",
            "LnL;",
            ">;"
        }
    .end annotation

    .line 1
    const-class v0, Lfw0;

    .line 2
    .line 3
    return-object v0
.end method

.method public final z()LZ20;
    .locals 3

    .line 1
    new-instance v0, LZ20;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    new-instance v1, Lr81;

    .line 7
    .line 8
    const/4 v2, 0x3

    .line 9
    invoke-direct {v1, v2}, Lr81;-><init>(I)V

    .line 10
    .line 11
    .line 12
    iput-object v1, v0, LZ20;->d:Ljava/lang/Object;

    .line 13
    .line 14
    new-instance v1, LsN;

    .line 15
    .line 16
    const/16 v2, 0xf

    .line 17
    .line 18
    invoke-direct {v1, v2}, LsN;-><init>(I)V

    .line 19
    .line 20
    .line 21
    iput-object v1, v0, LZ20;->e:Ljava/lang/Object;

    .line 22
    .line 23
    return-object v0
.end method
