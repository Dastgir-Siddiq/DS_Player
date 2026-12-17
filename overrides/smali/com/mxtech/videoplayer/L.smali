.class public final Lcom/mxtech/videoplayer/L;
.super Ljava/lang/Object;
.source "L.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mxtech/videoplayer/L$a;,
        Lcom/mxtech/videoplayer/L$b;
    }
.end annotation


# static fields
.field public static A:Landroid/text/style/ForegroundColorSpan;

.field public static B:LSj;

.field public static a:Lk8;

.field public static b:Ljava/lang/String;

.field public static c:Ljava/lang/String;

.field public static d:Z

.field public static e:I

.field public static f:I

.field public static g:I

.field public static h:I

.field public static i:I

.field public static j:I

.field public static k:I

.field public static l:Landroid/app/KeyguardManager;

.field public static m:Landroid/media/AudioManager;

.field public static n:I

.field public static o:I

.field public static p:I

.field public static q:LEw0;

.field public static final r:LAw0;

.field public static final s:LUW;

.field public static t:Lbr0;

.field public static final u:Ljava/util/ArrayList;

.field public static v:LpZ;

.field public static final w:Ljava/lang/StringBuilder;

.field public static x:Z

.field public static y:Landroid/content/pm/PackageInfo;

.field public static final z:[[I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 1
    const v0, 0x10100a0

    .line 2
    .line 3
    .line 4
    const/4 v1, 0x0

    .line 5
    new-instance v2, LAw0;

    .line 6
    .line 7
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    sput-object v2, Lcom/mxtech/videoplayer/L;->r:LAw0;

    .line 11
    .line 12
    new-instance v2, LUW;

    .line 13
    .line 14
    invoke-direct {v2}, LUW;-><init>()V

    .line 15
    .line 16
    .line 17
    sput-object v2, Lcom/mxtech/videoplayer/L;->s:LUW;

    .line 18
    .line 19
    new-instance v2, Ljava/util/ArrayList;

    .line 20
    .line 21
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 22
    .line 23
    .line 24
    sput-object v2, Lcom/mxtech/videoplayer/L;->u:Ljava/util/ArrayList;

    .line 25
    .line 26
    new-instance v2, Ljava/lang/StringBuilder;

    .line 27
    .line 28
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 29
    .line 30
    .line 31
    sput-object v2, Lcom/mxtech/videoplayer/L;->w:Ljava/lang/StringBuilder;

    .line 32
    .line 33
    sput-boolean v1, Lcom/mxtech/videoplayer/L;->x:Z

    .line 34
    .line 35
    const/4 v2, 0x2

    .line 36
    new-array v2, v2, [[I

    .line 37
    .line 38
    filled-new-array {v0}, [I

    .line 39
    .line 40
    .line 41
    move-result-object v3

    .line 42
    aput-object v3, v2, v1

    .line 43
    .line 44
    const v1, 0x10100a1

    .line 45
    .line 46
    .line 47
    filled-new-array {v0, v1}, [I

    .line 48
    .line 49
    .line 50
    move-result-object v0

    .line 51
    const/4 v1, 0x1

    .line 52
    aput-object v0, v2, v1

    .line 53
    .line 54
    sput-object v2, Lcom/mxtech/videoplayer/L;->z:[[I

    .line 55
    .line 56
    return-void
.end method

.method public static a(Landroid/app/Activity;Ljava/lang/CharSequence;I)Landroidx/appcompat/app/d;
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lcom/mxtech/videoplayer/L;->e(Landroid/content/Context;Ljava/lang/CharSequence;)Landroidx/appcompat/app/d;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    if-eqz p2, :cond_0

    .line 6
    .line 7
    invoke-virtual {p1, p2}, LK5;->setTitle(I)V

    .line 8
    .line 9
    .line 10
    :cond_0
    const/4 p2, 0x1

    .line 11
    invoke-virtual {p1, p2}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 12
    .line 13
    .line 14
    invoke-static {p0}, LPs;->i(Landroid/content/Context;)LPs;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    if-eqz p0, :cond_1

    .line 19
    .line 20
    invoke-virtual {p1, p0}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 21
    .line 22
    .line 23
    invoke-virtual {p0, p1}, LPs;->h(Landroid/app/Dialog;)V

    .line 24
    .line 25
    .line 26
    :cond_1
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    .line 27
    .line 28
    .line 29
    invoke-static {p1}, Lc6;->w(Landroid/app/Dialog;)V

    .line 30
    .line 31
    .line 32
    return-object p1
.end method

.method public static b(Ljava/lang/StringBuilder;Ljava/lang/String;[Ljava/lang/String;)V
    .locals 4

    .line 1
    const-string v0, "<alias>"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4
    .line 5
    .line 6
    const-string v0, "<family>"

    .line 7
    .line 8
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 9
    .line 10
    .line 11
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 12
    .line 13
    .line 14
    const-string p1, "</family>"

    .line 15
    .line 16
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 17
    .line 18
    .line 19
    const-string v1, "<accept>"

    .line 20
    .line 21
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 22
    .line 23
    .line 24
    array-length v1, p2

    .line 25
    const/4 v2, 0x0

    .line 26
    :goto_0
    if-ge v2, v1, :cond_0

    .line 27
    .line 28
    aget-object v3, p2, v2

    .line 29
    .line 30
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 31
    .line 32
    .line 33
    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 34
    .line 35
    .line 36
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 37
    .line 38
    .line 39
    add-int/lit8 v2, v2, 0x1

    .line 40
    .line 41
    goto :goto_0

    .line 42
    :cond_0
    const-string p1, "</accept>"

    .line 43
    .line 44
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 45
    .line 46
    .line 47
    const-string p1, "</alias>"

    .line 48
    .line 49
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 50
    .line 51
    .line 52
    return-void
.end method

.method public static c(Landroid/content/Context;)Z
    .locals 3

    .line 1
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    new-instance v0, Landroid/content/Intent;

    .line 6
    .line 7
    const-string v1, "android.intent.action.SEND"

    .line 8
    .line 9
    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 10
    .line 11
    .line 12
    const-string v1, "video/*"

    .line 13
    .line 14
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 15
    .line 16
    .line 17
    const/4 v1, 0x0

    .line 18
    :try_start_0
    invoke-virtual {p0, v0, v1}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 27
    .line 28
    .line 29
    move-result v0

    .line 30
    if-eqz v0, :cond_1

    .line 31
    .line 32
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    move-result-object v0

    .line 36
    check-cast v0, Landroid/content/pm/ResolveInfo;

    .line 37
    .line 38
    iget-object v0, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    .line 39
    .line 40
    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    .line 41
    .line 42
    const-string v2, "com.google.android.tv.frameworkpackagestubs"

    .line 43
    .line 44
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 45
    .line 46
    .line 47
    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 48
    if-nez v0, :cond_0

    .line 49
    .line 50
    const/4 p0, 0x1

    .line 51
    return p0

    .line 52
    :catch_0
    move-exception p0

    .line 53
    const-string v0, "MX"

    .line 54
    .line 55
    const-string v2, ""

    .line 56
    .line 57
    invoke-static {v0, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 58
    .line 59
    .line 60
    :cond_1
    return v1
.end method

.method public static d(Ljava/lang/String;)V
    .locals 5

    .line 1
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    invoke-static {p0}, Lcom/mxtech/io/Files;->d(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    const/4 p0, 0x0

    .line 9
    sget-object v2, Lcom/mxtech/videoplayer/L;->w:Ljava/lang/StringBuilder;

    .line 10
    .line 11
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 12
    .line 13
    .line 14
    const-string p0, "Font cache cleared in "

    .line 15
    .line 16
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 17
    .line 18
    .line 19
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    .line 20
    .line 21
    .line 22
    move-result-wide v3

    .line 23
    sub-long/2addr v3, v0

    .line 24
    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 25
    .line 26
    .line 27
    const-string p0, "ms"

    .line 28
    .line 29
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 30
    .line 31
    .line 32
    const-string p0, "MX"

    .line 33
    .line 34
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object v0

    .line 38
    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 39
    .line 40
    .line 41
    return-void
.end method

.method public static e(Landroid/content/Context;Ljava/lang/CharSequence;)Landroidx/appcompat/app/d;
    .locals 5
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "InflateParams"
        }
    .end annotation

    .line 1
    new-instance v0, Landroidx/appcompat/app/d$a;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Landroidx/appcompat/app/d$a;-><init>(Landroid/content/Context;)V

    .line 4
    .line 5
    .line 6
    const v1, 0x104000a

    .line 7
    .line 8
    .line 9
    const/4 v2, 0x0

    .line 10
    invoke-virtual {v0, v1, v2}, Landroidx/appcompat/app/d$a;->f(ILandroid/content/DialogInterface$OnClickListener;)V

    .line 11
    .line 12
    .line 13
    invoke-virtual {v0}, Landroidx/appcompat/app/d$a;->a()Landroidx/appcompat/app/d;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    invoke-virtual {v0}, Landroid/app/Dialog;->getLayoutInflater()Landroid/view/LayoutInflater;

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    const v3, 0x7f0d00db

    .line 22
    .line 23
    .line 24
    invoke-virtual {v1, v3, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 25
    .line 26
    .line 27
    move-result-object v1

    .line 28
    check-cast v1, Landroid/view/ViewGroup;

    .line 29
    .line 30
    const v2, 0x7f0a07df

    .line 31
    .line 32
    .line 33
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 34
    .line 35
    .line 36
    move-result-object v2

    .line 37
    check-cast v2, Landroid/widget/TextView;

    .line 38
    .line 39
    const v3, 0x7f0a01ee

    .line 40
    .line 41
    .line 42
    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 43
    .line 44
    .line 45
    move-result-object v3

    .line 46
    check-cast v3, Landroid/widget/TextView;

    .line 47
    .line 48
    const v4, 0x7f120313

    .line 49
    .line 50
    .line 51
    invoke-virtual {p0, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 52
    .line 53
    .line 54
    move-result-object p0

    .line 55
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 56
    .line 57
    .line 58
    invoke-virtual {v3, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 59
    .line 60
    .line 61
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/d;->n(Landroid/view/View;)V

    .line 62
    .line 63
    .line 64
    return-object v0
.end method

.method public static varargs native enableCapability([I)I
.end method

.method public static f()V
    .locals 3

    .line 1
    sget-object v0, LlV;->y:LlV;

    .line 2
    .line 3
    invoke-virtual {v0}, LlV;->getFilesDir()Ljava/io/File;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    new-instance v1, Ljava/io/File;

    .line 12
    .line 13
    const-string v2, "libavutil.mx.so"

    .line 14
    .line 15
    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 16
    .line 17
    .line 18
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 19
    .line 20
    .line 21
    new-instance v1, Ljava/io/File;

    .line 22
    .line 23
    const-string v2, "libavcodec.mx.so"

    .line 24
    .line 25
    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 26
    .line 27
    .line 28
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 29
    .line 30
    .line 31
    new-instance v1, Ljava/io/File;

    .line 32
    .line 33
    const-string v2, "libswresample.mx.so"

    .line 34
    .line 35
    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 36
    .line 37
    .line 38
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 39
    .line 40
    .line 41
    new-instance v1, Ljava/io/File;

    .line 42
    .line 43
    const-string v2, "libswscale.mx.so"

    .line 44
    .line 45
    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 49
    .line 50
    .line 51
    new-instance v1, Ljava/io/File;

    .line 52
    .line 53
    const-string v2, "libavformat.mx.so"

    .line 54
    .line 55
    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 56
    .line 57
    .line 58
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 59
    .line 60
    .line 61
    new-instance v1, Ljava/io/File;

    .line 62
    .line 63
    const-string v2, "libavutil.so"

    .line 64
    .line 65
    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 66
    .line 67
    .line 68
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 69
    .line 70
    .line 71
    new-instance v1, Ljava/io/File;

    .line 72
    .line 73
    const-string v2, "libavcodec.so"

    .line 74
    .line 75
    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 76
    .line 77
    .line 78
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 79
    .line 80
    .line 81
    new-instance v1, Ljava/io/File;

    .line 82
    .line 83
    const-string v2, "libswresample.so"

    .line 84
    .line 85
    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 86
    .line 87
    .line 88
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 89
    .line 90
    .line 91
    new-instance v1, Ljava/io/File;

    .line 92
    .line 93
    const-string v2, "libswscale.so"

    .line 94
    .line 95
    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 96
    .line 97
    .line 98
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 99
    .line 100
    .line 101
    new-instance v1, Ljava/io/File;

    .line 102
    .line 103
    const-string v2, "libavformat.so"

    .line 104
    .line 105
    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 106
    .line 107
    .line 108
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 109
    .line 110
    .line 111
    return-void
.end method

.method public static g()V
    .locals 3

    .line 1
    sget-object v0, LlV;->A:LM90;

    .line 2
    .line 3
    iget-object v0, v0, LM90;->d:Landroid/content/SharedPreferences;

    .line 4
    .line 5
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    const-string v1, "omxdecoder.2"

    .line 10
    .line 11
    const/4 v2, 0x0

    .line 12
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 13
    .line 14
    .line 15
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 16
    .line 17
    .line 18
    return-void
.end method

.method public static native getAvailableAudioDevices()I
.end method

.method public static native getAvailableHWDecoders()I
.end method

.method public static getCodecLibPath()Ljava/lang/String;
    .locals 3

    .line 1
    sget-object v0, Lcom/mxtech/videoplayer/L;->c:Ljava/lang/String;

    .line 2
    .line 3
    const-string v1, "com.mxtech."

    .line 4
    .line 5
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-nez v0, :cond_ds_pkg

    sget-object v0, Lcom/mxtech/videoplayer/L;->c:Ljava/lang/String;

    const-string v1, "com.ds."

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    :cond_ds_pkg

    .line 10
    .line 11
    :try_start_0
    sget-object v0, LlV;->y:LlV;

    .line 12
    .line 13
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    sget-object v1, Lcom/mxtech/videoplayer/L;->c:Ljava/lang/String;

    .line 18
    .line 19
    const/4 v2, 0x0

    .line 20
    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 25
    .line 26
    return-object v0

    .line 27
    :catch_0
    move-exception v0

    .line 28
    const-string v1, "MX"

    .line 29
    .line 30
    const-string v2, ""

    .line 31
    .line 32
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 33
    .line 34
    .line 35
    const/4 v0, 0x0

    .line 36
    return-object v0

    .line 37
    :cond_0
    sget-object v0, Lcom/mxtech/videoplayer/L;->c:Ljava/lang/String;

    .line 38
    .line 39
    return-object v0
.end method

.method public static native getCurrentHWDecoder()I
.end method

.method public static native getPreferredHWDecoder()I
.end method

.method public static h()Lcom/mxtech/videoplayer/L$a;
    .locals 11

    .line 1
    sget v0, Lcom/mxtech/os/Cpu;->b:I

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    const/4 v2, 0x0

    .line 5
    const-wide/16 v3, 0x1

    .line 6
    .line 7
    const-wide/16 v5, 0x0

    .line 8
    .line 9
    const-string v7, "MX"

    .line 10
    .line 11
    if-eq v0, v1, :cond_7

    .line 12
    .line 13
    const/4 v1, 0x2

    .line 14
    if-eq v0, v1, :cond_4

    .line 15
    .line 16
    const/4 v1, 0x3

    .line 17
    if-eq v0, v1, :cond_3

    .line 18
    .line 19
    const/4 v1, 0x4

    .line 20
    if-eq v0, v1, :cond_1

    .line 21
    .line 22
    const/4 v1, 0x5

    .line 23
    if-eq v0, v1, :cond_0

    .line 24
    .line 25
    new-instance v1, Ljava/lang/StringBuilder;

    .line 26
    .line 27
    const-string v3, "Unknown CPU family: "

    .line 28
    .line 29
    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 30
    .line 31
    .line 32
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 33
    .line 34
    .line 35
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object v0

    .line 39
    invoke-static {v7, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 40
    .line 41
    .line 42
    goto/16 :goto_1

    .line 43
    .line 44
    :cond_0
    new-instance v0, Lcom/mxtech/videoplayer/L$a;

    .line 45
    .line 46
    const-string v1, "x86_64"

    .line 47
    .line 48
    filled-new-array {v1}, [Ljava/lang/String;

    .line 49
    .line 50
    .line 51
    move-result-object v1

    .line 52
    const-string v2, "com.mxtech.ffmpeg.x86_64"

    .line 53
    .line 54
    const-string v3, "x86-64"

    .line 55
    .line 56
    invoke-direct {v0, v2, v3, v1}, Lcom/mxtech/videoplayer/L$a;-><init>(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 57
    .line 58
    .line 59
    return-object v0

    .line 60
    :cond_1
    sget-wide v0, Lcom/mxtech/os/Cpu;->c:J

    .line 61
    .line 62
    const-wide/16 v3, 0x2

    .line 63
    .line 64
    and-long/2addr v3, v0

    .line 65
    cmp-long v8, v3, v5

    .line 66
    .line 67
    if-eqz v8, :cond_2

    .line 68
    .line 69
    new-instance v0, Lcom/mxtech/videoplayer/L$a;

    .line 70
    .line 71
    const-string v1, "arm64"

    .line 72
    .line 73
    const-string v2, "armv8"

    .line 74
    .line 75
    const-string v3, "neon64"

    .line 76
    .line 77
    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object v1

    .line 81
    const-string v2, "com.mxtech.ffmpeg.v8"

    .line 82
    .line 83
    const-string v3, "ARMv8 NEON"

    .line 84
    .line 85
    invoke-direct {v0, v2, v3, v1}, Lcom/mxtech/videoplayer/L$a;-><init>(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 86
    .line 87
    .line 88
    return-object v0

    .line 89
    :cond_2
    new-instance v3, Ljava/lang/StringBuilder;

    .line 90
    .line 91
    const-string v4, "Unsupported ARMv8 feature: "

    .line 92
    .line 93
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 94
    .line 95
    .line 96
    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 97
    .line 98
    .line 99
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 100
    .line 101
    .line 102
    move-result-object v0

    .line 103
    invoke-static {v7, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 104
    .line 105
    .line 106
    goto :goto_1

    .line 107
    :cond_3
    const-string v0, "MIPS family is no longer supported."

    .line 108
    .line 109
    invoke-static {v7, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 110
    .line 111
    .line 112
    goto :goto_1

    .line 113
    :cond_4
    sget-wide v0, Lcom/mxtech/os/Cpu;->c:J

    .line 114
    .line 115
    and-long/2addr v3, v0

    .line 116
    cmp-long v8, v3, v5

    .line 117
    .line 118
    if-nez v8, :cond_6

    .line 119
    .line 120
    sget v3, Lm30;->a:I

    .line 121
    .line 122
    const/16 v4, 0x578

    .line 123
    .line 124
    if-ne v3, v4, :cond_5

    .line 125
    .line 126
    goto :goto_0

    .line 127
    :cond_5
    new-instance v3, Ljava/lang/StringBuilder;

    .line 128
    .line 129
    const-string v4, "Unsupported x86 feature: "

    .line 130
    .line 131
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 132
    .line 133
    .line 134
    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 135
    .line 136
    .line 137
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 138
    .line 139
    .line 140
    move-result-object v0

    .line 141
    invoke-static {v7, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 142
    .line 143
    .line 144
    return-object v2

    .line 145
    :cond_6
    :goto_0
    new-instance v0, Lcom/mxtech/videoplayer/L$a;

    .line 146
    .line 147
    const-string v1, "com.mxtech.ffmpeg.x86"

    .line 148
    .line 149
    const-string v2, "x86"

    .line 150
    .line 151
    filled-new-array {v2}, [Ljava/lang/String;

    .line 152
    .line 153
    .line 154
    move-result-object v3

    .line 155
    invoke-direct {v0, v1, v2, v3}, Lcom/mxtech/videoplayer/L$a;-><init>(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 156
    .line 157
    .line 158
    return-object v0

    .line 159
    :cond_7
    sget-wide v0, Lcom/mxtech/os/Cpu;->c:J

    .line 160
    .line 161
    const-wide/16 v8, 0x4

    .line 162
    .line 163
    and-long/2addr v8, v0

    .line 164
    cmp-long v10, v8, v5

    .line 165
    .line 166
    if-eqz v10, :cond_8

    .line 167
    .line 168
    new-instance v0, Lcom/mxtech/videoplayer/L$a;

    .line 169
    .line 170
    const-string v1, "neon"

    .line 171
    .line 172
    filled-new-array {v1}, [Ljava/lang/String;

    .line 173
    .line 174
    .line 175
    move-result-object v1

    .line 176
    const-string v2, "com.mxtech.ffmpeg.v7_neon"

    .line 177
    .line 178
    const-string v3, "ARMv7 NEON"

    .line 179
    .line 180
    invoke-direct {v0, v2, v3, v1}, Lcom/mxtech/videoplayer/L$a;-><init>(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 181
    .line 182
    .line 183
    return-object v0

    .line 184
    :cond_8
    and-long/2addr v3, v0

    .line 185
    cmp-long v8, v3, v5

    .line 186
    .line 187
    if-eqz v8, :cond_9

    .line 188
    .line 189
    const-string v0, "Tegra2 is no longer supported."

    .line 190
    .line 191
    invoke-static {v7, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 192
    .line 193
    .line 194
    goto :goto_1

    .line 195
    :cond_9
    const-wide/16 v3, 0x8

    .line 196
    .line 197
    and-long/2addr v0, v3

    .line 198
    cmp-long v3, v0, v5

    .line 199
    .line 200
    if-eqz v3, :cond_a

    .line 201
    .line 202
    const-string v0, "ARMv6 family is no longer supported."

    .line 203
    .line 204
    invoke-static {v7, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 205
    .line 206
    .line 207
    goto :goto_1

    .line 208
    :cond_a
    const-string v0, "ARMv5 family is no longer supported."

    .line 209
    .line 210
    invoke-static {v7, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 211
    .line 212
    .line 213
    :goto_1
    return-object v2
.end method

.method public static i(Ljava/lang/String;)J
    .locals 4

    .line 1
    new-instance v0, Ljava/util/zip/Adler32;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/zip/Adler32;-><init>()V

    .line 4
    .line 5
    .line 6
    const/16 v1, 0x2000

    .line 7
    .line 8
    new-array v1, v1, [B

    .line 9
    .line 10
    new-instance v2, Ljava/io/FileInputStream;

    .line 11
    .line 12
    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    :goto_0
    :try_start_0
    invoke-virtual {v2, v1}, Ljava/io/InputStream;->read([B)I

    .line 16
    .line 17
    .line 18
    move-result p0

    .line 19
    if-ltz p0, :cond_0

    .line 20
    .line 21
    const/4 v3, 0x0

    .line 22
    invoke-virtual {v0, v1, v3, p0}, Ljava/util/zip/Adler32;->update([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 23
    .line 24
    .line 25
    goto :goto_0

    .line 26
    :catchall_0
    move-exception p0

    .line 27
    goto :goto_1

    .line 28
    :cond_0
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 29
    .line 30
    .line 31
    invoke-virtual {v0}, Ljava/util/zip/Adler32;->getValue()J

    .line 32
    .line 33
    .line 34
    move-result-wide v0

    .line 35
    return-wide v0

    .line 36
    :goto_1
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 37
    .line 38
    .line 39
    throw p0
.end method

.method public static j(Ljava/lang/CharSequence;)Landroid/text/SpannableString;
    .locals 4

    .line 1
    sget-object v0, Lcom/mxtech/videoplayer/L;->A:Landroid/text/style/ForegroundColorSpan;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    new-instance v0, Landroid/text/style/ForegroundColorSpan;

    .line 6
    .line 7
    sget-object v1, LlV;->y:LlV;

    .line 8
    .line 9
    invoke-virtual {v1}, LlV;->getResources()Landroid/content/res/Resources;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    const v2, 0x7f0605ed

    .line 14
    .line 15
    .line 16
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    .line 17
    .line 18
    .line 19
    move-result v1

    .line 20
    invoke-direct {v0, v1}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    .line 21
    .line 22
    .line 23
    sput-object v0, Lcom/mxtech/videoplayer/L;->A:Landroid/text/style/ForegroundColorSpan;

    .line 24
    .line 25
    :cond_0
    invoke-static {p0}, Landroid/text/SpannableString;->valueOf(Ljava/lang/CharSequence;)Landroid/text/SpannableString;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    sget-object v1, Lcom/mxtech/videoplayer/L;->A:Landroid/text/style/ForegroundColorSpan;

    .line 30
    .line 31
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    .line 32
    .line 33
    .line 34
    move-result p0

    .line 35
    const/16 v2, 0x21

    .line 36
    .line 37
    const/4 v3, 0x0

    .line 38
    invoke-virtual {v0, v1, v3, p0, v2}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 39
    .line 40
    .line 41
    return-object v0
.end method

.method public static k()Landroid/app/KeyguardManager;
    .locals 2

    .line 1
    sget-object v0, Lcom/mxtech/videoplayer/L;->l:Landroid/app/KeyguardManager;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    sget-object v0, LlV;->y:LlV;

    .line 6
    .line 7
    const-string v1, "keyguard"

    .line 8
    .line 9
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    check-cast v0, Landroid/app/KeyguardManager;

    .line 14
    .line 15
    sput-object v0, Lcom/mxtech/videoplayer/L;->l:Landroid/app/KeyguardManager;

    .line 16
    .line 17
    :cond_0
    sget-object v0, Lcom/mxtech/videoplayer/L;->l:Landroid/app/KeyguardManager;

    .line 18
    .line 19
    return-object v0
.end method

.method public static l()Landroid/content/pm/PackageInfo;
    .locals 3

    .line 1
    sget-object v0, Lcom/mxtech/videoplayer/L;->y:Landroid/content/pm/PackageInfo;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    :try_start_0
    sget-object v0, LlV;->y:LlV;

    .line 6
    .line 7
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    sget-object v1, LlV;->y:LlV;

    .line 12
    .line 13
    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    const/4 v2, 0x0

    .line 18
    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    sput-object v0, Lcom/mxtech/videoplayer/L;->y:Landroid/content/pm/PackageInfo;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 23
    .line 24
    goto :goto_0

    .line 25
    :catch_0
    move-exception v0

    .line 26
    const-string v1, "MX"

    .line 27
    .line 28
    const-string v2, ""

    .line 29
    .line 30
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 31
    .line 32
    .line 33
    new-instance v0, Ljava/lang/RuntimeException;

    .line 34
    .line 35
    const-string v1, "Cannot read my package info."

    .line 36
    .line 37
    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 38
    .line 39
    .line 40
    throw v0

    .line 41
    :cond_0
    :goto_0
    sget-object v0, Lcom/mxtech/videoplayer/L;->y:Landroid/content/pm/PackageInfo;

    .line 42
    .line 43
    return-object v0
.end method

.method private static native loadHWDecoder(I)I
.end method

.method public static m()LpZ;
    .locals 1

    .line 1
    sget-object v0, Lcom/mxtech/videoplayer/L;->v:LpZ;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    new-instance v0, LpZ;

    .line 6
    .line 7
    invoke-direct {v0}, LpZ;-><init>()V

    .line 8
    .line 9
    .line 10
    sput-object v0, Lcom/mxtech/videoplayer/L;->v:LpZ;

    .line 11
    .line 12
    :cond_0
    sget-object v0, Lcom/mxtech/videoplayer/L;->v:LpZ;

    .line 13
    .line 14
    return-object v0
.end method

.method public static n()LSj;
    .locals 3

    .line 1
    sget-object v0, Lcom/mxtech/videoplayer/L;->B:LSj;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    new-instance v0, LSj;

    .line 6
    .line 7
    sget-object v1, LlV;->y:LlV;

    .line 8
    .line 9
    invoke-virtual {v1}, LlV;->getResources()Landroid/content/res/Resources;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    const v2, 0x1060010

    .line 14
    .line 15
    .line 16
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    .line 17
    .line 18
    .line 19
    move-result v1

    .line 20
    invoke-direct {v0, v1}, LSj;-><init>(I)V

    .line 21
    .line 22
    .line 23
    sput-object v0, Lcom/mxtech/videoplayer/L;->B:LSj;

    .line 24
    .line 25
    :cond_0
    sget-object v0, Lcom/mxtech/videoplayer/L;->B:LSj;

    .line 26
    .line 27
    return-object v0
.end method

.method public static native native_init(Landroid/content/Context;IIILjava/lang/Object;Ljava/lang/String;Ljava/lang/String;IIII)V
.end method

.method public static o()Ljava/lang/String;
    .locals 2

    .line 1
    invoke-static {}, Lcom/mxtech/videoplayer/L;->h()Lcom/mxtech/videoplayer/L$a;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    iget-object v0, v0, Lcom/mxtech/videoplayer/L$a;->a:Ljava/lang/String;

    .line 8
    .line 9
    const/16 v1, 0x12

    .line 10
    .line 11
    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    return-object v0

    .line 16
    :cond_0
    const-string v0, ""

    .line 17
    .line 18
    return-object v0
.end method

.method public static p(Lcom/mxtech/videoplayer/pro/App;Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 1
    const/4 v0, 0x0

    .line 2
    const/4 v1, 0x1

    .line 3
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    const-string v2, "android.os.SystemProperties"

    .line 8
    .line 9
    invoke-virtual {p0, v2}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    const-string v2, "get"

    .line 14
    .line 15
    new-array v3, v1, [Ljava/lang/Class;

    .line 16
    .line 17
    const-class v4, Ljava/lang/String;

    .line 18
    .line 19
    aput-object v4, v3, v0

    .line 20
    .line 21
    invoke-virtual {p0, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 22
    .line 23
    .line 24
    move-result-object v2

    .line 25
    new-array v1, v1, [Ljava/lang/Object;

    .line 26
    .line 27
    aput-object p1, v1, v0

    .line 28
    .line 29
    invoke-virtual {v2, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    check-cast p0, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 34
    .line 35
    return-object p0

    .line 36
    :catch_0
    move-exception p0

    .line 37
    new-instance p1, Landroid/util/NoSuchPropertyException;

    .line 38
    .line 39
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object p0

    .line 43
    invoke-direct {p1, p0}, Landroid/util/NoSuchPropertyException;-><init>(Ljava/lang/String;)V

    .line 44
    .line 45
    .line 46
    throw p1
.end method

.method public static q()Z
    .locals 3

    .line 1
    sget-object v0, LlV;->y:LlV;

    .line 2
    .line 3
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 8
    .line 9
    const/16 v2, 0x1a

    .line 10
    .line 11
    if-lt v1, v2, :cond_0

    .line 12
    .line 13
    const-string v1, "android.software.picture_in_picture"

    .line 14
    .line 15
    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    .line 16
    .line 17
    .line 18
    move-result v0

    .line 19
    if-eqz v0, :cond_0

    .line 20
    .line 21
    const/4 v0, 0x1

    .line 22
    goto :goto_0

    .line 23
    :cond_0
    const/4 v0, 0x0

    .line 24
    :goto_0
    return v0
.end method

.method public static r(Z)V
    .locals 5

    .line 1
    invoke-static {}, LV90;->g0()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x1

    .line 6
    const/4 v2, 0x0

    .line 7
    const/4 v3, 0x0

    .line 8
    if-eqz v0, :cond_2

    .line 9
    .line 10
    invoke-static {}, Lcom/mxtech/videoplayer/L;->getAvailableHWDecoders()I

    .line 11
    .line 12
    .line 13
    move-result v0

    .line 14
    invoke-static {}, Lcom/mxtech/videoplayer/L;->getPreferredHWDecoder()I

    .line 15
    .line 16
    .line 17
    move-result v4

    .line 18
    not-int v4, v4

    .line 19
    and-int/2addr v0, v4

    .line 20
    if-eqz v0, :cond_2

    .line 21
    .line 22
    invoke-static {v0}, Lcom/mxtech/videoplayer/L;->loadHWDecoder(I)I

    .line 23
    .line 24
    .line 25
    move-result v0

    .line 26
    if-eqz v0, :cond_0

    .line 27
    .line 28
    const/4 v0, 0x1

    .line 29
    goto :goto_0

    .line 30
    :cond_0
    const/4 v0, 0x0

    .line 31
    :goto_0
    sput-boolean v0, Lcom/mxtech/videoplayer/L;->d:Z

    .line 32
    .line 33
    if-eqz v0, :cond_1

    .line 34
    .line 35
    return-void

    .line 36
    :cond_1
    sget-object v0, LlV;->A:LM90;

    .line 37
    .line 38
    iget-object v0, v0, LM90;->d:Landroid/content/SharedPreferences;

    .line 39
    .line 40
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 41
    .line 42
    .line 43
    move-result-object v0

    .line 44
    const-string v4, "omxdecoder.alt"

    .line 45
    .line 46
    invoke-interface {v0, v4}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 47
    .line 48
    .line 49
    if-eqz p0, :cond_3

    .line 50
    .line 51
    invoke-static {}, LlV;->k()Landroid/content/ContextWrapper;

    .line 52
    .line 53
    .line 54
    move-result-object v3

    .line 55
    const v4, 0x7f120542

    .line 56
    .line 57
    .line 58
    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 59
    .line 60
    .line 61
    move-result-object v3

    .line 62
    goto :goto_1

    .line 63
    :cond_2
    move-object v0, v3

    .line 64
    :cond_3
    :goto_1
    const/4 v4, 0x3

    .line 65
    invoke-static {v4}, Lcom/mxtech/videoplayer/L;->loadHWDecoder(I)I

    .line 66
    .line 67
    .line 68
    move-result v4

    .line 69
    if-eqz v4, :cond_4

    .line 70
    .line 71
    goto :goto_2

    .line 72
    :cond_4
    const/4 v1, 0x0

    .line 73
    :goto_2
    sput-boolean v1, Lcom/mxtech/videoplayer/L;->d:Z

    .line 74
    .line 75
    if-nez v1, :cond_14

    .line 76
    .line 77
    if-eqz p0, :cond_6

    .line 78
    .line 79
    invoke-static {}, LlV;->k()Landroid/content/ContextWrapper;

    .line 80
    .line 81
    .line 82
    move-result-object p0

    .line 83
    const v1, 0x7f120543

    .line 84
    .line 85
    .line 86
    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 87
    .line 88
    .line 89
    move-result-object p0

    .line 90
    if-eqz v3, :cond_5

    .line 91
    .line 92
    new-instance v1, Ljava/lang/StringBuilder;

    .line 93
    .line 94
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 95
    .line 96
    .line 97
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 98
    .line 99
    .line 100
    const/16 v3, 0xa

    .line 101
    .line 102
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 103
    .line 104
    .line 105
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 106
    .line 107
    .line 108
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 109
    .line 110
    .line 111
    move-result-object v3

    .line 112
    goto :goto_3

    .line 113
    :cond_5
    move-object v3, p0

    .line 114
    :cond_6
    :goto_3
    sget-object p0, LlV;->A:LM90;

    .line 115
    .line 116
    iget-object p0, p0, LM90;->d:Landroid/content/SharedPreferences;

    .line 117
    .line 118
    const-string v1, "omxdecoder.2"

    .line 119
    .line 120
    invoke-interface {p0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    .line 121
    .line 122
    .line 123
    move-result p0

    .line 124
    if-eqz p0, :cond_8

    .line 125
    .line 126
    if-nez v0, :cond_7

    .line 127
    .line 128
    sget-object p0, LlV;->A:LM90;

    .line 129
    .line 130
    iget-object p0, p0, LM90;->d:Landroid/content/SharedPreferences;

    .line 131
    .line 132
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 133
    .line 134
    .line 135
    move-result-object v0

    .line 136
    :cond_7
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 137
    .line 138
    .line 139
    :cond_8
    sget-object p0, LlV;->A:LM90;

    .line 140
    .line 141
    iget-object p0, p0, LM90;->d:Landroid/content/SharedPreferences;

    .line 142
    .line 143
    const-string v1, "omxdecoder_local"

    .line 144
    .line 145
    invoke-interface {p0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    .line 146
    .line 147
    .line 148
    move-result p0

    .line 149
    if-eqz p0, :cond_a

    .line 150
    .line 151
    if-nez v0, :cond_9

    .line 152
    .line 153
    sget-object p0, LlV;->A:LM90;

    .line 154
    .line 155
    iget-object p0, p0, LM90;->d:Landroid/content/SharedPreferences;

    .line 156
    .line 157
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 158
    .line 159
    .line 160
    move-result-object v0

    .line 161
    :cond_9
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 162
    .line 163
    .line 164
    :cond_a
    sget-object p0, LlV;->A:LM90;

    .line 165
    .line 166
    iget-object p0, p0, LM90;->d:Landroid/content/SharedPreferences;

    .line 167
    .line 168
    const-string v1, "omxdecoder_net"

    .line 169
    .line 170
    invoke-interface {p0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    .line 171
    .line 172
    .line 173
    move-result p0

    .line 174
    if-eqz p0, :cond_c

    .line 175
    .line 176
    if-nez v0, :cond_b

    .line 177
    .line 178
    sget-object p0, LlV;->A:LM90;

    .line 179
    .line 180
    iget-object p0, p0, LM90;->d:Landroid/content/SharedPreferences;

    .line 181
    .line 182
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 183
    .line 184
    .line 185
    move-result-object v0

    .line 186
    :cond_b
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 187
    .line 188
    .line 189
    :cond_c
    sget-object p0, LlV;->A:LM90;

    .line 190
    .line 191
    iget-object p0, p0, LM90;->d:Landroid/content/SharedPreferences;

    .line 192
    .line 193
    const-string v1, "try_hw_if_omx_fails.2"

    .line 194
    .line 195
    invoke-interface {p0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    .line 196
    .line 197
    .line 198
    move-result p0

    .line 199
    if-eqz p0, :cond_e

    .line 200
    .line 201
    if-nez v0, :cond_d

    .line 202
    .line 203
    sget-object p0, LlV;->A:LM90;

    .line 204
    .line 205
    iget-object p0, p0, LM90;->d:Landroid/content/SharedPreferences;

    .line 206
    .line 207
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 208
    .line 209
    .line 210
    move-result-object v0

    .line 211
    :cond_d
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 212
    .line 213
    .line 214
    :cond_e
    sget-object p0, LlV;->A:LM90;

    .line 215
    .line 216
    iget-object p0, p0, LM90;->d:Landroid/content/SharedPreferences;

    .line 217
    .line 218
    const-string v1, "try_omx_if_hw_fails"

    .line 219
    .line 220
    invoke-interface {p0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    .line 221
    .line 222
    .line 223
    move-result p0

    .line 224
    if-eqz p0, :cond_10

    .line 225
    .line 226
    if-nez v0, :cond_f

    .line 227
    .line 228
    sget-object p0, LlV;->A:LM90;

    .line 229
    .line 230
    iget-object p0, p0, LM90;->d:Landroid/content/SharedPreferences;

    .line 231
    .line 232
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 233
    .line 234
    .line 235
    move-result-object v0

    .line 236
    :cond_f
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 237
    .line 238
    .line 239
    :cond_10
    sget-object p0, LlV;->A:LM90;

    .line 240
    .line 241
    iget-object p0, p0, LM90;->d:Landroid/content/SharedPreferences;

    .line 242
    .line 243
    const-string v1, "omx_video_codecs.3"

    .line 244
    .line 245
    invoke-interface {p0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    .line 246
    .line 247
    .line 248
    move-result p0

    .line 249
    if-eqz p0, :cond_12

    .line 250
    .line 251
    if-nez v0, :cond_11

    .line 252
    .line 253
    sget-object p0, LlV;->A:LM90;

    .line 254
    .line 255
    iget-object p0, p0, LM90;->d:Landroid/content/SharedPreferences;

    .line 256
    .line 257
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 258
    .line 259
    .line 260
    move-result-object v0

    .line 261
    :cond_11
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 262
    .line 263
    .line 264
    :cond_12
    sget-object p0, LlV;->A:LM90;

    .line 265
    .line 266
    iget-object p0, p0, LM90;->d:Landroid/content/SharedPreferences;

    .line 267
    .line 268
    const-string v1, "omx_audio_codecs"

    .line 269
    .line 270
    invoke-interface {p0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    .line 271
    .line 272
    .line 273
    move-result p0

    .line 274
    if-eqz p0, :cond_14

    .line 275
    .line 276
    if-nez v0, :cond_13

    .line 277
    .line 278
    sget-object p0, LlV;->A:LM90;

    .line 279
    .line 280
    iget-object p0, p0, LM90;->d:Landroid/content/SharedPreferences;

    .line 281
    .line 282
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 283
    .line 284
    .line 285
    move-result-object p0

    .line 286
    move-object v0, p0

    .line 287
    :cond_13
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 288
    .line 289
    .line 290
    :cond_14
    if-eqz v0, :cond_15

    .line 291
    .line 292
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 293
    .line 294
    .line 295
    :cond_15
    if-eqz v3, :cond_16

    .line 296
    .line 297
    invoke-static {}, LlV;->k()Landroid/content/ContextWrapper;

    .line 298
    .line 299
    .line 300
    move-result-object p0

    .line 301
    invoke-static {p0, v3, v2}, Lox0;->d(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 302
    .line 303
    .line 304
    :cond_16
    return-void
.end method

.method public static s(Ljava/lang/String;Ljava/lang/Appendable;)V
    .locals 8

    .line 1
    const/4 v0, 0x1

    .line 2
    const/4 v1, 0x0

    .line 3
    const/4 v2, 0x0

    .line 4
    :goto_0
    const/16 v3, 0x5b

    .line 5
    .line 6
    invoke-virtual {p0, v3, v2}, Ljava/lang/String;->indexOf(II)I

    .line 7
    .line 8
    .line 9
    move-result v3

    .line 10
    if-ltz v3, :cond_7

    .line 11
    .line 12
    const/16 v4, 0x5d

    .line 13
    .line 14
    invoke-virtual {p0, v4, v3}, Ljava/lang/String;->indexOf(II)I

    .line 15
    .line 16
    .line 17
    move-result v4

    .line 18
    if-lez v4, :cond_7

    .line 19
    .line 20
    add-int/2addr v3, v0

    .line 21
    invoke-virtual {p0, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object v5

    .line 25
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 26
    .line 27
    .line 28
    const/4 v6, -0x1

    .line 29
    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    .line 30
    .line 31
    .line 32
    move-result v7

    .line 33
    sparse-switch v7, :sswitch_data_0

    .line 34
    .line 35
    .line 36
    goto :goto_1

    .line 37
    :sswitch_0
    const-string v7, "Settings"

    .line 38
    .line 39
    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 40
    .line 41
    .line 42
    move-result v5

    .line 43
    if-nez v5, :cond_0

    .line 44
    .line 45
    goto :goto_1

    .line 46
    :cond_0
    const/4 v6, 0x6

    .line 47
    goto :goto_1

    .line 48
    :sswitch_1
    const-string v7, "Folders"

    .line 49
    .line 50
    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 51
    .line 52
    .line 53
    move-result v5

    .line 54
    if-nez v5, :cond_1

    .line 55
    .line 56
    goto :goto_1

    .line 57
    :cond_1
    const/4 v6, 0x5

    .line 58
    goto :goto_1

    .line 59
    :sswitch_2
    const-string v7, "List"

    .line 60
    .line 61
    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 62
    .line 63
    .line 64
    move-result v5

    .line 65
    if-nez v5, :cond_2

    .line 66
    .line 67
    goto :goto_1

    .line 68
    :cond_2
    const/4 v6, 0x4

    .line 69
    goto :goto_1

    .line 70
    :sswitch_3
    const-string v7, "Help"

    .line 71
    .line 72
    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 73
    .line 74
    .line 75
    move-result v5

    .line 76
    if-nez v5, :cond_3

    .line 77
    .line 78
    goto :goto_1

    .line 79
    :cond_3
    const/4 v6, 0x3

    .line 80
    goto :goto_1

    .line 81
    :sswitch_4
    const-string v7, "Decoder"

    .line 82
    .line 83
    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 84
    .line 85
    .line 86
    move-result v5

    .line 87
    if-nez v5, :cond_4

    .line 88
    .line 89
    goto :goto_1

    .line 90
    :cond_4
    const/4 v6, 0x2

    .line 91
    goto :goto_1

    .line 92
    :sswitch_5
    const-string v7, "Resume"

    .line 93
    .line 94
    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 95
    .line 96
    .line 97
    move-result v5

    .line 98
    if-nez v5, :cond_5

    .line 99
    .line 100
    goto :goto_1

    .line 101
    :cond_5
    const/4 v6, 0x1

    .line 102
    goto :goto_1

    .line 103
    :sswitch_6
    const-string v7, "Player"

    .line 104
    .line 105
    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 106
    .line 107
    .line 108
    move-result v5

    .line 109
    if-nez v5, :cond_6

    .line 110
    .line 111
    goto :goto_1

    .line 112
    :cond_6
    const/4 v6, 0x0

    .line 113
    :goto_1
    packed-switch v6, :pswitch_data_0

    .line 114
    .line 115
    .line 116
    invoke-interface {p1, p0, v2, v3}, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;II)Ljava/lang/Appendable;

    .line 117
    .line 118
    .line 119
    move v2, v3

    .line 120
    goto :goto_0

    .line 121
    :pswitch_0
    const v5, 0x7f1206e1

    .line 122
    .line 123
    .line 124
    goto :goto_2

    .line 125
    :pswitch_1
    const v5, 0x7f12016d

    .line 126
    .line 127
    .line 128
    goto :goto_2

    .line 129
    :pswitch_2
    const v5, 0x7f120161

    .line 130
    .line 131
    .line 132
    goto :goto_2

    .line 133
    :pswitch_3
    const v5, 0x7f120384

    .line 134
    .line 135
    .line 136
    goto :goto_2

    .line 137
    :pswitch_4
    const v5, 0x7f1201fb

    .line 138
    .line 139
    .line 140
    goto :goto_2

    .line 141
    :pswitch_5
    const v5, 0x7f120681

    .line 142
    .line 143
    .line 144
    goto :goto_2

    .line 145
    :pswitch_6
    const v5, 0x7f120168

    .line 146
    .line 147
    .line 148
    :goto_2
    invoke-interface {p1, p0, v2, v3}, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;II)Ljava/lang/Appendable;

    .line 149
    .line 150
    .line 151
    invoke-static {}, LlV;->k()Landroid/content/ContextWrapper;

    .line 152
    .line 153
    .line 154
    move-result-object v2

    .line 155
    invoke-virtual {v2, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 156
    .line 157
    .line 158
    move-result-object v2

    .line 159
    invoke-interface {p1, v2}, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    .line 160
    .line 161
    .line 162
    move v2, v4

    .line 163
    goto/16 :goto_0

    .line 164
    .line 165
    :cond_7
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 166
    .line 167
    .line 168
    move-result v0

    .line 169
    invoke-interface {p1, p0, v2, v0}, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;II)Ljava/lang/Appendable;

    .line 170
    .line 171
    .line 172
    return-void

    .line 173
    :sswitch_data_0
    .sparse-switch
        -0x715c78ff -> :sswitch_6
        -0x6e4d4bb3 -> :sswitch_5
        -0x40d7bbdc -> :sswitch_4
        0x224361 -> :sswitch_3
        0x2424be -> :sswitch_2
        0x3a7f09a5 -> :sswitch_1
        0x595d2043 -> :sswitch_0
    .end sparse-switch

    .line 174
    .line 175
    .line 176
    .line 177
    .line 178
    .line 179
    .line 180
    .line 181
    .line 182
    .line 183
    .line 184
    .line 185
    .line 186
    .line 187
    .line 188
    .line 189
    .line 190
    .line 191
    .line 192
    .line 193
    .line 194
    .line 195
    .line 196
    .line 197
    .line 198
    .line 199
    .line 200
    .line 201
    .line 202
    .line 203
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static native setPreferredAudioDevice(I)V
.end method

.method public static t(Landroid/app/Activity;)V
    .locals 2

    .line 1
    :try_start_0
    sget-object v0, LlV;->y:LlV;

    .line 2
    .line 3
    invoke-virtual {v0}, LlV;->a()Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    if-eqz v1, :cond_0

    .line 12
    .line 13
    const/4 v0, 0x0

    .line 14
    sput-object v0, LlV;->C:Ljava/util/Locale;

    .line 15
    .line 16
    goto :goto_0

    .line 17
    :cond_0
    const/4 v1, 0x3

    .line 18
    invoke-static {v1, v0}, LFT;->d(ILjava/lang/String;)Ljava/util/Locale;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    sput-object v0, LlV;->C:Ljava/util/Locale;

    .line 23
    .line 24
    :goto_0
    new-instance v0, LSF0;

    .line 25
    .line 26
    const/16 v1, 0x11

    .line 27
    .line 28
    invoke-direct {v0, v1}, LSF0;-><init>(I)V

    .line 29
    .line 30
    .line 31
    invoke-static {v0}, LZw;->b(Ljava/lang/Object;)V

    .line 32
    .line 33
    .line 34
    new-instance v0, Landroid/content/Intent;

    .line 35
    .line 36
    sget-object v1, LlV;->y:LlV;

    .line 37
    .line 38
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 39
    .line 40
    .line 41
    const-class v1, Lcom/mxtech/videoplayer/pro/ActivityWelcomeMX;

    .line 42
    .line 43
    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 44
    .line 45
    .line 46
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 47
    .line 48
    .line 49
    sget-object p0, Le2;->a:Ljava/util/WeakHashMap;

    .line 50
    .line 51
    invoke-virtual {p0}, Ljava/util/WeakHashMap;->keySet()Ljava/util/Set;

    .line 52
    .line 53
    .line 54
    move-result-object p0

    .line 55
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 56
    .line 57
    .line 58
    move-result-object p0

    .line 59
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 60
    .line 61
    .line 62
    move-result v0

    .line 63
    if-eqz v0, :cond_1

    .line 64
    .line 65
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 66
    .line 67
    .line 68
    move-result-object v0

    .line 69
    check-cast v0, Landroid/app/Activity;

    .line 70
    .line 71
    invoke-virtual {v0}, Landroid/app/Activity;->finish()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 72
    .line 73
    .line 74
    goto :goto_1

    .line 75
    :catch_0
    move-exception p0

    .line 76
    const-string v0, "MX"

    .line 77
    .line 78
    const-string v1, ""

    .line 79
    .line 80
    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 81
    .line 82
    .line 83
    :cond_1
    return-void
.end method

.method public static u(Landroid/content/SharedPreferences$Editor;)V
    .locals 1

    .line 1
    const-string v0, "custom_codec_checksum"

    .line 2
    .line 3
    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 4
    .line 5
    .line 6
    const-string v0, "custom_codec.date.libffmpeg"

    .line 7
    .line 8
    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 9
    .line 10
    .line 11
    const-string v0, "custom_codec.size.libffmpeg"

    .line 12
    .line 13
    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method public static v(Landroid/app/Activity;I)V
    .locals 2

    .line 1
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    goto :goto_0

    .line 8
    :cond_0
    new-instance v0, Landroidx/appcompat/app/d$a;

    .line 9
    .line 10
    invoke-direct {v0, p0}, Landroidx/appcompat/app/d$a;-><init>(Landroid/content/Context;)V

    .line 11
    .line 12
    .line 13
    invoke-virtual {v0, p1}, Landroidx/appcompat/app/d$a;->b(I)V

    .line 14
    .line 15
    .line 16
    const p1, 0x104000a

    .line 17
    .line 18
    .line 19
    const/4 v1, 0x0

    .line 20
    invoke-virtual {v0, p1, v1}, Landroidx/appcompat/app/d$a;->f(ILandroid/content/DialogInterface$OnClickListener;)V

    .line 21
    .line 22
    .line 23
    invoke-static {p0}, LPs;->i(Landroid/content/Context;)LPs;

    .line 24
    .line 25
    .line 26
    move-result-object p1

    .line 27
    invoke-virtual {v0}, Landroidx/appcompat/app/d$a;->a()Landroidx/appcompat/app/d;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    const/4 v1, 0x1

    .line 32
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 33
    .line 34
    .line 35
    if-eqz p1, :cond_1

    .line 36
    .line 37
    invoke-virtual {p1, v0}, LPs;->h(Landroid/app/Dialog;)V

    .line 38
    .line 39
    .line 40
    :cond_1
    new-instance v1, Lcom/mxtech/videoplayer/j;

    .line 41
    .line 42
    invoke-direct {v1, p1, p0}, Lcom/mxtech/videoplayer/j;-><init>(LPs;Landroid/app/Activity;)V

    .line 43
    .line 44
    .line 45
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 46
    .line 47
    .line 48
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 49
    .line 50
    .line 51
    invoke-static {v0}, Lc6;->w(Landroid/app/Dialog;)V

    .line 52
    .line 53
    .line 54
    :goto_0
    return-void
.end method

.method public static w(Landroid/app/Activity;Lcom/mxtech/videoplayer/L$b;)V
    .locals 3

    .line 1
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    return-void

    .line 8
    :cond_0
    new-instance v0, Landroidx/appcompat/app/d$a;

    .line 9
    .line 10
    invoke-direct {v0, p0}, Landroidx/appcompat/app/d$a;-><init>(Landroid/content/Context;)V

    .line 11
    .line 12
    .line 13
    const v1, 0x7f12067f

    .line 14
    .line 15
    .line 16
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/d$a;->b(I)V

    .line 17
    .line 18
    .line 19
    new-instance v1, Lcom/mxtech/videoplayer/g;

    .line 20
    .line 21
    invoke-direct {v1, p1}, Lcom/mxtech/videoplayer/g;-><init>(Lcom/mxtech/videoplayer/L$b;)V

    .line 22
    .line 23
    .line 24
    const/high16 v2, 0x1040000

    .line 25
    .line 26
    invoke-virtual {v0, v2, v1}, Landroidx/appcompat/app/d$a;->d(ILandroid/content/DialogInterface$OnClickListener;)V

    .line 27
    .line 28
    .line 29
    new-instance v1, Lcom/mxtech/videoplayer/h;

    .line 30
    .line 31
    invoke-direct {v1, p0, p1}, Lcom/mxtech/videoplayer/h;-><init>(Landroid/app/Activity;Lcom/mxtech/videoplayer/L$b;)V

    .line 32
    .line 33
    .line 34
    const v2, 0x104000a

    .line 35
    .line 36
    .line 37
    invoke-virtual {v0, v2, v1}, Landroidx/appcompat/app/d$a;->f(ILandroid/content/DialogInterface$OnClickListener;)V

    .line 38
    .line 39
    .line 40
    invoke-static {p0}, LPs;->i(Landroid/content/Context;)LPs;

    .line 41
    .line 42
    .line 43
    move-result-object v1

    .line 44
    invoke-virtual {v0}, Landroidx/appcompat/app/d$a;->a()Landroidx/appcompat/app/d;

    .line 45
    .line 46
    .line 47
    move-result-object v0

    .line 48
    const/4 v2, 0x1

    .line 49
    invoke-virtual {v0, v2}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 50
    .line 51
    .line 52
    if-eqz v1, :cond_1

    .line 53
    .line 54
    invoke-virtual {v1, v0}, LPs;->h(Landroid/app/Dialog;)V

    .line 55
    .line 56
    .line 57
    :cond_1
    new-instance v2, Lcom/mxtech/videoplayer/i;

    .line 58
    .line 59
    invoke-direct {v2, v1, p1, p0}, Lcom/mxtech/videoplayer/i;-><init>(LPs;Lcom/mxtech/videoplayer/L$b;Landroid/app/Activity;)V

    .line 60
    .line 61
    .line 62
    invoke-virtual {v0, v2}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 63
    .line 64
    .line 65
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 66
    .line 67
    .line 68
    invoke-static {v0}, Lc6;->w(Landroid/app/Dialog;)V

    .line 69
    .line 70
    .line 71
    return-void
.end method

.method public static x()V
    .locals 2

    .line 1
    sget-object v0, LlV;->A:LM90;

    .line 2
    .line 3
    iget-object v0, v0, LM90;->d:Landroid/content/SharedPreferences;

    .line 4
    .line 5
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    const-string v1, "custom_codec"

    .line 10
    .line 11
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 12
    .line 13
    .line 14
    invoke-static {v0}, Lcom/mxtech/videoplayer/L;->u(Landroid/content/SharedPreferences$Editor;)V

    .line 15
    .line 16
    .line 17
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 18
    .line 19
    .line 20
    const/4 v0, 0x0

    .line 21
    sput-object v0, Lcom/mxtech/videoplayer/L;->b:Ljava/lang/String;

    .line 22
    .line 23
    invoke-static {}, Lcom/mxtech/videoplayer/L;->f()V

    .line 24
    .line 25
    .line 26
    return-void
.end method

.method public static y(Z)V
    .locals 18

    .line 1
    sget-object v0, LlV;->A:LM90;

    .line 2
    .line 3
    iget-object v0, v0, LM90;->d:Landroid/content/SharedPreferences;

    .line 4
    .line 5
    const-string v1, "ssa_broken_font_ignore"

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
    const/4 v1, 0x2

    .line 13
    if-eqz v0, :cond_0

    .line 14
    .line 15
    const/4 v3, 0x2

    .line 16
    goto :goto_0

    .line 17
    :cond_0
    const/4 v3, 0x0

    .line 18
    :goto_0
    invoke-static {}, LV90;->l()Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object v4

    .line 22
    sget-object v0, LlV;->A:LM90;

    .line 23
    .line 24
    iget-object v0, v0, LM90;->d:Landroid/content/SharedPreferences;

    .line 25
    .line 26
    const-string v5, "font_cache.version"

    .line 27
    .line 28
    invoke-interface {v0, v5, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    .line 29
    .line 30
    .line 31
    move-result v0

    .line 32
    const/4 v6, 0x1

    .line 33
    const-string v7, "MX"

    .line 34
    .line 35
    if-ge v0, v6, :cond_1

    .line 36
    .line 37
    sget-object v0, LlV;->A:LM90;

    .line 38
    .line 39
    iget-object v0, v0, LM90;->d:Landroid/content/SharedPreferences;

    .line 40
    .line 41
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 42
    .line 43
    .line 44
    move-result-object v0

    .line 45
    invoke-interface {v0, v5, v6}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 46
    .line 47
    .line 48
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 49
    .line 50
    .line 51
    sget-object v0, LlV;->y:LlV;

    .line 52
    .line 53
    invoke-virtual {v0}, LlV;->getCacheDir()Ljava/io/File;

    .line 54
    .line 55
    .line 56
    move-result-object v0

    .line 57
    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object v0

    .line 61
    const-string v5, "font"

    .line 62
    .line 63
    invoke-static {v0, v5}, Lcom/mxtech/io/Files;->G(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object v0

    .line 67
    invoke-static {v0}, Lcom/mxtech/videoplayer/L;->d(Ljava/lang/String;)V

    .line 68
    .line 69
    .line 70
    new-instance v5, Ljava/lang/StringBuilder;

    .line 71
    .line 72
    const-string v8, "Removed old font cache directory "

    .line 73
    .line 74
    invoke-direct {v5, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 75
    .line 76
    .line 77
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 78
    .line 79
    .line 80
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 81
    .line 82
    .line 83
    move-result-object v0

    .line 84
    invoke-static {v7, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 85
    .line 86
    .line 87
    :cond_1
    new-instance v5, Ljava/io/File;

    .line 88
    .line 89
    sget-object v0, LlV;->y:LlV;

    .line 90
    .line 91
    invoke-virtual {v0}, LlV;->getFilesDir()Ljava/io/File;

    .line 92
    .line 93
    .line 94
    move-result-object v0

    .line 95
    const-string v8, "font.conf"

    .line 96
    .line 97
    invoke-direct {v5, v0, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 98
    .line 99
    .line 100
    sget-object v0, LlV;->y:LlV;

    .line 101
    .line 102
    invoke-virtual {v0}, Landroid/content/Context;->getNoBackupFilesDir()Ljava/io/File;

    .line 103
    .line 104
    .line 105
    move-result-object v0

    .line 106
    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    .line 107
    .line 108
    .line 109
    move-result-object v0

    .line 110
    const-string v8, "font_cache"

    .line 111
    .line 112
    invoke-static {v0, v8}, Lcom/mxtech/io/Files;->G(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 113
    .line 114
    .line 115
    move-result-object v8

    .line 116
    const/4 v9, 0x3

    .line 117
    const-string v10, ""

    .line 118
    .line 119
    if-nez p0, :cond_15

    .line 120
    .line 121
    const-string v0, "/system/fonts"

    .line 122
    .line 123
    filled-new-array {v0, v4}, [Ljava/lang/String;

    .line 124
    .line 125
    .line 126
    move-result-object v0

    .line 127
    invoke-virtual {v5}, Ljava/io/File;->length()J

    .line 128
    .line 129
    .line 130
    move-result-wide v11

    .line 131
    const-wide/16 v13, 0x0

    .line 132
    .line 133
    cmp-long v15, v11, v13

    .line 134
    .line 135
    if-nez v15, :cond_2

    .line 136
    .line 137
    goto/16 :goto_8

    .line 138
    .line 139
    :cond_2
    invoke-static {}, Landroid/util/Xml;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    .line 140
    .line 141
    .line 142
    move-result-object v11

    .line 143
    :try_start_0
    new-instance v12, Ljava/io/BufferedReader;

    .line 144
    .line 145
    new-instance v13, Ljava/io/FileReader;

    .line 146
    .line 147
    invoke-direct {v13, v5}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    .line 148
    .line 149
    .line 150
    invoke-direct {v12, v13}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 151
    .line 152
    .line 153
    new-instance v13, Ljava/util/ArrayList;

    .line 154
    .line 155
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 156
    .line 157
    .line 158
    move-result-object v0

    .line 159
    invoke-direct {v13, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 160
    .line 161
    .line 162
    :try_start_1
    invoke-interface {v11, v12}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/Reader;)V

    .line 163
    .line 164
    .line 165
    invoke-interface {v11}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    .line 166
    .line 167
    .line 168
    move-result v0

    .line 169
    const/4 v14, 0x0

    .line 170
    const/4 v15, 0x0

    .line 171
    const/16 v16, 0x0

    .line 172
    .line 173
    const/16 v17, 0x0

    .line 174
    .line 175
    :goto_1
    if-eq v0, v6, :cond_13

    .line 176
    .line 177
    if-eq v0, v1, :cond_7

    .line 178
    .line 179
    if-eq v0, v9, :cond_7

    .line 180
    .line 181
    const/4 v9, 0x4

    .line 182
    if-eq v0, v9, :cond_3

    .line 183
    .line 184
    goto/16 :goto_4

    .line 185
    .line 186
    :cond_3
    if-eqz v15, :cond_4

    .line 187
    .line 188
    invoke-interface {v11}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    .line 189
    .line 190
    .line 191
    move-result-object v0

    .line 192
    invoke-virtual {v13, v0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 193
    .line 194
    .line 195
    goto/16 :goto_4

    .line 196
    .line 197
    :catchall_0
    move-exception v0

    .line 198
    goto/16 :goto_6

    .line 199
    .line 200
    :cond_4
    if-eqz v16, :cond_12

    .line 201
    .line 202
    if-eqz v14, :cond_6

    .line 203
    .line 204
    :cond_5
    :try_start_2
    invoke-virtual {v12}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 205
    .line 206
    .line 207
    goto/16 :goto_8

    .line 208
    .line 209
    :catch_0
    move-exception v0

    .line 210
    goto/16 :goto_7

    .line 211
    .line 212
    :cond_6
    :try_start_3
    invoke-interface {v11}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    .line 213
    .line 214
    .line 215
    move-result-object v0

    .line 216
    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 217
    .line 218
    .line 219
    move-result v0

    .line 220
    if-eqz v0, :cond_5

    .line 221
    .line 222
    const/4 v14, 0x1

    .line 223
    goto/16 :goto_4

    .line 224
    .line 225
    :cond_7
    invoke-interface {v11}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    .line 226
    .line 227
    .line 228
    move-result-object v9

    .line 229
    invoke-virtual {v9}, Ljava/lang/String;->hashCode()I

    .line 230
    .line 231
    .line 232
    move-result v2

    .line 233
    const v1, -0x19d67235

    .line 234
    .line 235
    .line 236
    if-eq v2, v1, :cond_a

    .line 237
    .line 238
    const v1, -0x16bd27af

    .line 239
    .line 240
    .line 241
    if-eq v2, v1, :cond_9

    .line 242
    .line 243
    const v1, 0x1848d

    .line 244
    .line 245
    .line 246
    if-eq v2, v1, :cond_8

    .line 247
    .line 248
    goto :goto_2

    .line 249
    :cond_8
    const-string v1, "dir"

    .line 250
    .line 251
    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 252
    .line 253
    .line 254
    move-result v1

    .line 255
    if-eqz v1, :cond_b

    .line 256
    .line 257
    const/4 v1, 0x1

    .line 258
    goto :goto_3

    .line 259
    :cond_9
    const-string v1, "fontconfig"

    .line 260
    .line 261
    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 262
    .line 263
    .line 264
    move-result v1

    .line 265
    if-eqz v1, :cond_b

    .line 266
    .line 267
    const/4 v1, 0x0

    .line 268
    goto :goto_3

    .line 269
    :cond_a
    const-string v1, "cachedir"

    .line 270
    .line 271
    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 272
    .line 273
    .line 274
    move-result v1

    .line 275
    if-eqz v1, :cond_b

    .line 276
    .line 277
    const/4 v1, 0x2

    .line 278
    goto :goto_3

    .line 279
    :cond_b
    :goto_2
    const/4 v1, -0x1

    .line 280
    :goto_3
    if-eqz v1, :cond_10

    .line 281
    .line 282
    if-eq v1, v6, :cond_e

    .line 283
    .line 284
    const/4 v2, 0x2

    .line 285
    if-eq v1, v2, :cond_c

    .line 286
    .line 287
    goto :goto_4

    .line 288
    :cond_c
    if-eqz v17, :cond_12

    .line 289
    .line 290
    invoke-interface {v11}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    .line 291
    .line 292
    .line 293
    move-result v1

    .line 294
    if-ne v1, v2, :cond_12

    .line 295
    .line 296
    if-ne v0, v2, :cond_d

    .line 297
    .line 298
    const/16 v16, 0x1

    .line 299
    .line 300
    goto :goto_4

    .line 301
    :cond_d
    const/16 v16, 0x0

    .line 302
    .line 303
    goto :goto_4

    .line 304
    :cond_e
    const/4 v2, 0x2

    .line 305
    if-eqz v17, :cond_12

    .line 306
    .line 307
    invoke-interface {v11}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    .line 308
    .line 309
    .line 310
    move-result v1

    .line 311
    if-ne v1, v2, :cond_12

    .line 312
    .line 313
    if-ne v0, v2, :cond_f

    .line 314
    .line 315
    const/4 v15, 0x1

    .line 316
    goto :goto_4

    .line 317
    :cond_f
    const/4 v15, 0x0

    .line 318
    goto :goto_4

    .line 319
    :cond_10
    const/4 v2, 0x2

    .line 320
    invoke-interface {v11}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    .line 321
    .line 322
    .line 323
    move-result v1

    .line 324
    if-ne v1, v6, :cond_12

    .line 325
    .line 326
    if-ne v0, v2, :cond_11

    .line 327
    .line 328
    const/16 v17, 0x1

    .line 329
    .line 330
    goto :goto_4

    .line 331
    :cond_11
    const/16 v17, 0x0

    .line 332
    .line 333
    :cond_12
    :goto_4
    invoke-interface {v11}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    .line 334
    .line 335
    .line 336
    move-result v0

    .line 337
    const/4 v1, 0x2

    .line 338
    const/4 v2, 0x0

    .line 339
    const/4 v9, 0x3

    .line 340
    goto/16 :goto_1

    .line 341
    .line 342
    :cond_13
    if-eqz v14, :cond_14

    .line 343
    .line 344
    invoke-virtual {v13}, Ljava/util/ArrayList;->size()I

    .line 345
    .line 346
    .line 347
    move-result v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 348
    if-nez v0, :cond_14

    .line 349
    .line 350
    const/4 v0, 0x1

    .line 351
    goto :goto_5

    .line 352
    :cond_14
    const/4 v0, 0x0

    .line 353
    :goto_5
    :try_start_4
    invoke-virtual {v12}, Ljava/io/BufferedReader;->close()V

    .line 354
    .line 355
    .line 356
    move v2, v0

    .line 357
    goto :goto_8

    .line 358
    :goto_6
    invoke-virtual {v12}, Ljava/io/BufferedReader;->close()V

    .line 359
    .line 360
    .line 361
    throw v0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 362
    :goto_7
    invoke-static {v7, v10, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 363
    .line 364
    .line 365
    const/4 v2, 0x0

    .line 366
    :goto_8
    if-eqz v2, :cond_15

    .line 367
    .line 368
    goto/16 :goto_d

    .line 369
    .line 370
    :cond_15
    invoke-static {v8}, Lcom/mxtech/io/Files;->mkdirs(Ljava/lang/String;)Z

    .line 371
    .line 372
    .line 373
    sget-object v0, Lcom/mxtech/videoplayer/L;->w:Ljava/lang/StringBuilder;

    .line 374
    .line 375
    const/4 v1, 0x0

    .line 376
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 377
    .line 378
    .line 379
    const-string v1, "<?xml version=\"1.0\"?>"

    .line 380
    .line 381
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 382
    .line 383
    .line 384
    const-string v1, "<!DOCTYPE fontconfig SYSTEM \"fonts.dtd\">"

    .line 385
    .line 386
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 387
    .line 388
    .line 389
    const-string v1, "<fontconfig>"

    .line 390
    .line 391
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 392
    .line 393
    .line 394
    const-string v1, "<dir>/system/fonts</dir>"

    .line 395
    .line 396
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 397
    .line 398
    .line 399
    const-string v1, "<dir>"

    .line 400
    .line 401
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 402
    .line 403
    .line 404
    invoke-static {v4}, Landroid/text/TextUtils;->htmlEncode(Ljava/lang/String;)Ljava/lang/String;

    .line 405
    .line 406
    .line 407
    move-result-object v1

    .line 408
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 409
    .line 410
    .line 411
    const-string v1, "</dir>"

    .line 412
    .line 413
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 414
    .line 415
    .line 416
    const-string v1, "<cachedir>"

    .line 417
    .line 418
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 419
    .line 420
    .line 421
    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 422
    .line 423
    .line 424
    const-string v1, "</cachedir>"

    .line 425
    .line 426
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 427
    .line 428
    .line 429
    const/4 v1, 0x2

    .line 430
    and-int/2addr v1, v3

    .line 431
    const-string v2, "</match>"

    .line 432
    .line 433
    const-string v3, "</edit>"

    .line 434
    .line 435
    const-string v4, "<string>sans-serif</string>"

    .line 436
    .line 437
    if-eqz v1, :cond_16

    .line 438
    .line 439
    const-string v1, "DFHSGothic-W7"

    .line 440
    .line 441
    const-string v8, "DFPHSGothic-W7"

    .line 442
    .line 443
    const-string v9, "DFGHSGothic-W7"

    .line 444
    .line 445
    filled-new-array {v1, v8, v9}, [Ljava/lang/String;

    .line 446
    .line 447
    .line 448
    move-result-object v1

    .line 449
    const/4 v8, 0x0

    .line 450
    const/4 v9, 0x3

    .line 451
    :goto_9
    if-ge v8, v9, :cond_16

    .line 452
    .line 453
    aget-object v11, v1, v8

    .line 454
    .line 455
    const-string v12, "<match target=\"pattern\">"

    .line 456
    .line 457
    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 458
    .line 459
    .line 460
    const-string v12, "<test qual=\"any\" name=\"family\">"

    .line 461
    .line 462
    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 463
    .line 464
    .line 465
    const-string v12, "<string>"

    .line 466
    .line 467
    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 468
    .line 469
    .line 470
    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 471
    .line 472
    .line 473
    const-string v11, "</string>"

    .line 474
    .line 475
    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 476
    .line 477
    .line 478
    const-string v11, "</test>"

    .line 479
    .line 480
    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 481
    .line 482
    .line 483
    const-string v11, "<edit name=\"family\" mode=\"assign\" binding=\"same\">"

    .line 484
    .line 485
    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 486
    .line 487
    .line 488
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 489
    .line 490
    .line 491
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 492
    .line 493
    .line 494
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 495
    .line 496
    .line 497
    add-int/lit8 v8, v8, 0x1

    .line 498
    .line 499
    goto :goto_9

    .line 500
    :cond_16
    const-string v1, "<match>"

    .line 501
    .line 502
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 503
    .line 504
    .line 505
    const-string v1, "<edit name=\"family\" mode=\"append_last\">"

    .line 506
    .line 507
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 508
    .line 509
    .line 510
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 511
    .line 512
    .line 513
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 514
    .line 515
    .line 516
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 517
    .line 518
    .line 519
    const-string v1, "Times New Roman"

    .line 520
    .line 521
    const-string v2, "Times"

    .line 522
    .line 523
    const-string v3, "Droid Serif"

    .line 524
    .line 525
    filled-new-array {v1, v2, v3}, [Ljava/lang/String;

    .line 526
    .line 527
    .line 528
    move-result-object v1

    .line 529
    const-string v2, "serif"

    .line 530
    .line 531
    invoke-static {v0, v2, v1}, Lcom/mxtech/videoplayer/L;->b(Ljava/lang/StringBuilder;Ljava/lang/String;[Ljava/lang/String;)V

    .line 532
    .line 533
    .line 534
    const-string v1, "Arial"

    .line 535
    .line 536
    const-string v2, "Roboto"

    .line 537
    .line 538
    const-string v3, "Droid Sans"

    .line 539
    .line 540
    filled-new-array {v1, v2, v3}, [Ljava/lang/String;

    .line 541
    .line 542
    .line 543
    move-result-object v1

    .line 544
    const-string v2, "sans-serif"

    .line 545
    .line 546
    invoke-static {v0, v2, v1}, Lcom/mxtech/videoplayer/L;->b(Ljava/lang/StringBuilder;Ljava/lang/String;[Ljava/lang/String;)V

    .line 547
    .line 548
    .line 549
    const-string v1, "Courier New"

    .line 550
    .line 551
    const-string v2, "Courier"

    .line 552
    .line 553
    const-string v3, "Droid Sans Mono"

    .line 554
    .line 555
    filled-new-array {v1, v2, v3}, [Ljava/lang/String;

    .line 556
    .line 557
    .line 558
    move-result-object v1

    .line 559
    const-string v2, "monospace"

    .line 560
    .line 561
    invoke-static {v0, v2, v1}, Lcom/mxtech/videoplayer/L;->b(Ljava/lang/StringBuilder;Ljava/lang/String;[Ljava/lang/String;)V

    .line 562
    .line 563
    .line 564
    const-string v1, "</fontconfig>"

    .line 565
    .line 566
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 567
    .line 568
    .line 569
    :try_start_5
    new-instance v1, Ljava/io/FileWriter;

    .line 570
    .line 571
    const/4 v2, 0x0

    .line 572
    invoke-direct {v1, v5, v2}, Ljava/io/FileWriter;-><init>(Ljava/io/File;Z)V
    :try_end_5
    .catch Ljava/io/FileNotFoundException; {:try_start_5 .. :try_end_5} :catch_2
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1

    .line 573
    .line 574
    .line 575
    :try_start_6
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 576
    .line 577
    .line 578
    move-result-object v0

    .line 579
    invoke-virtual {v1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 580
    .line 581
    .line 582
    invoke-virtual {v1}, Ljava/io/Writer;->flush()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 583
    .line 584
    .line 585
    :try_start_7
    invoke-virtual {v1}, Ljava/io/Writer;->close()V

    .line 586
    .line 587
    .line 588
    const-class v0, Lcom/mxtech/videoplayer/ActivityScreen;

    .line 589
    .line 590
    invoke-static {v0}, Le2;->c(Ljava/lang/Class;)Ljava/util/ArrayList;

    .line 591
    .line 592
    .line 593
    move-result-object v0

    .line 594
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 595
    .line 596
    .line 597
    move-result-object v0

    .line 598
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 599
    .line 600
    .line 601
    move-result v1

    .line 602
    if-eqz v1, :cond_17

    .line 603
    .line 604
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 605
    .line 606
    .line 607
    move-result-object v1

    .line 608
    check-cast v1, Lcom/mxtech/videoplayer/ActivityScreen;

    .line 609
    .line 610
    iget-object v1, v1, Lcom/mxtech/videoplayer/ActivityScreen;->i0:Lcom/mxtech/videoplayer/l;

    .line 611
    .line 612
    invoke-virtual {v1, v6}, Lcom/mxtech/videoplayer/l;->d(Z)V

    .line 613
    .line 614
    .line 615
    goto :goto_a

    .line 616
    :catch_1
    move-exception v0

    .line 617
    goto :goto_b

    .line 618
    :catch_2
    move-exception v0

    .line 619
    goto :goto_c

    .line 620
    :catchall_1
    move-exception v0

    .line 621
    invoke-virtual {v1}, Ljava/io/Writer;->close()V

    .line 622
    .line 623
    .line 624
    throw v0
    :try_end_7
    .catch Ljava/io/FileNotFoundException; {:try_start_7 .. :try_end_7} :catch_2
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_1

    .line 625
    :goto_b
    invoke-static {v7, v10, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 626
    .line 627
    .line 628
    goto :goto_d

    .line 629
    :goto_c
    invoke-static {v7, v10, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 630
    .line 631
    .line 632
    :cond_17
    :goto_d
    return-void
.end method
