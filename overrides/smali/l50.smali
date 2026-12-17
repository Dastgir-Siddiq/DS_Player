.class public final Ll50;
.super Lmb;
.source "MxImageDownloader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ll50$a;
    }
.end annotation


# instance fields
.field public d:LqX;


# virtual methods
.method public final a(Ljava/lang/String;Landroid/util/Pair;)Ljava/io/InputStream;
    .locals 2

    .line 1
    const-string v0, "usb:///"

    .line 2
    .line 3
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    invoke-virtual {p0, p1, p2}, Ll50;->d(Ljava/lang/String;Landroid/util/Pair;)Ljava/io/InputStream;

    .line 10
    .line 11
    .line 12
    move-result-object p1

    .line 13
    return-object p1

    .line 14
    :cond_0
    const-string v0, "smb://"

    .line 15
    .line 16
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 17
    .line 18
    .line 19
    move-result v0

    .line 20
    if-eqz v0, :cond_1

    .line 21
    .line 22
    invoke-virtual {p0, p1, p2}, Ll50;->d(Ljava/lang/String;Landroid/util/Pair;)Ljava/io/InputStream;

    .line 23
    .line 24
    .line 25
    move-result-object p1

    .line 26
    return-object p1

    .line 27
    :cond_1
    invoke-static {p1}, LOL$a;->d(Ljava/lang/String;)LOL$a;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    .line 32
    .line 33
    .line 34
    move-result v0

    .line 35
    if-eqz v0, :cond_6

    .line 36
    .line 37
    const/4 v1, 0x1

    .line 38
    if-eq v0, v1, :cond_6

    .line 39
    .line 40
    const/4 v1, 0x2

    .line 41
    if-eq v0, v1, :cond_5

    .line 42
    .line 43
    const/4 p2, 0x3

    .line 44
    if-eq v0, p2, :cond_4

    .line 45
    .line 46
    const/4 p2, 0x4

    .line 47
    iget-object v1, p0, Lmb;->a:Landroid/content/Context;

    .line 48
    .line 49
    if-eq v0, p2, :cond_3

    .line 50
    .line 51
    const/4 p2, 0x5

    .line 52
    if-ne v0, p2, :cond_2

    .line 53
    .line 54
    sget-object p2, LOL$a;->p:LOL$a;

    .line 55
    .line 56
    invoke-virtual {p2, p1}, LOL$a;->c(Ljava/lang/String;)Ljava/lang/String;

    .line 57
    .line 58
    .line 59
    move-result-object p1

    .line 60
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 61
    .line 62
    .line 63
    move-result p1

    .line 64
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 65
    .line 66
    .line 67
    move-result-object p2

    .line 68
    invoke-virtual {p2, p1}, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;

    .line 69
    .line 70
    .line 71
    move-result-object p1

    .line 72
    return-object p1

    .line 73
    :cond_2
    new-instance p2, Ljava/lang/UnsupportedOperationException;

    .line 74
    .line 75
    const-string v0, "UIL doesn\'t support scheme(protocol) by default ["

    .line 76
    .line 77
    const-string v1, "]. You should implement this support yourself (BaseImageDownloader.getStreamFromOtherSource(...))"

    .line 78
    .line 79
    invoke-static {v0, p1, v1}, Lrf;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 80
    .line 81
    .line 82
    move-result-object p1

    .line 83
    invoke-direct {p2, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 84
    .line 85
    .line 86
    throw p2

    .line 87
    :cond_3
    sget-object p2, LOL$a;->n:LOL$a;

    .line 88
    .line 89
    invoke-virtual {p2, p1}, LOL$a;->c(Ljava/lang/String;)Ljava/lang/String;

    .line 90
    .line 91
    .line 92
    move-result-object p1

    .line 93
    invoke-virtual {v1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    .line 94
    .line 95
    .line 96
    move-result-object p2

    .line 97
    invoke-virtual {p2, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    .line 98
    .line 99
    .line 100
    move-result-object p1

    .line 101
    return-object p1

    .line 102
    :cond_4
    invoke-virtual {p0, p1}, Lmb;->c(Ljava/lang/String;)Ljava/io/InputStream;

    .line 103
    .line 104
    .line 105
    move-result-object p1

    .line 106
    return-object p1

    .line 107
    :cond_5
    invoke-virtual {p0, p1, p2}, Ll50;->d(Ljava/lang/String;Landroid/util/Pair;)Ljava/io/InputStream;

    .line 108
    .line 109
    .line 110
    move-result-object p1

    .line 111
    return-object p1

    .line 112
    :cond_6
    invoke-virtual {p0, p1, p2}, Ll50;->e(Ljava/lang/String;Landroid/util/Pair;)LQl;

    .line 113
    .line 114
    .line 115
    move-result-object p1

    .line 116
    return-object p1
.end method

.method public final d(Ljava/lang/String;Landroid/util/Pair;)Ljava/io/InputStream;
    .locals 8

    .line 1
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x0

    .line 6
    const/4 v2, 0x0

    .line 7
    const/4 v3, 0x1

    .line 8
    if-nez v0, :cond_6

    .line 9
    .line 10
    const-string v0, "__mx__apk__"

    .line 11
    .line 12
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 13
    .line 14
    .line 15
    move-result v0

    .line 16
    if-eqz v0, :cond_6

    .line 17
    .line 18
    invoke-virtual {p0, v3, p1}, Ll50;->g(ILjava/lang/String;)Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    monitor-enter p0

    .line 23
    :try_start_0
    iget-object v3, p0, Lmb;->a:Landroid/content/Context;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 24
    .line 25
    if-nez v3, :cond_0

    .line 26
    .line 27
    monitor-exit p0

    .line 28
    goto :goto_2

    .line 29
    :cond_0
    :try_start_1
    const-string v3, "file://"

    .line 30
    .line 31
    invoke-virtual {p1, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    .line 32
    .line 33
    .line 34
    move-result v3

    .line 35
    const-string v4, "__mx__apk__"

    .line 36
    .line 37
    invoke-virtual {p1, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    .line 38
    .line 39
    .line 40
    move-result v4

    .line 41
    const-string v5, ""

    .line 42
    .line 43
    const-string v6, ""

    .line 44
    .line 45
    const/4 v7, -0x1

    .line 46
    if-eq v4, v7, :cond_2

    .line 47
    .line 48
    if-ne v3, v7, :cond_1

    .line 49
    .line 50
    goto :goto_0

    .line 51
    :cond_1
    const/4 v2, 0x7

    .line 52
    :goto_0
    invoke-virtual {p1, v2, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 53
    .line 54
    .line 55
    move-result-object v5

    .line 56
    add-int/lit8 v4, v4, 0xb

    .line 57
    .line 58
    invoke-virtual {p1, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 59
    .line 60
    .line 61
    move-result-object v6

    .line 62
    goto :goto_1

    .line 63
    :catchall_0
    move-exception p1

    .line 64
    goto :goto_3

    .line 65
    :cond_2
    :goto_1
    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 66
    .line 67
    .line 68
    move-result p1

    .line 69
    if-nez p1, :cond_3

    .line 70
    .line 71
    iget-object p1, p0, Lmb;->a:Landroid/content/Context;

    .line 72
    .line 73
    invoke-static {p1, v6}, Lfa0;->b(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    .line 74
    .line 75
    .line 76
    move-result-object v1

    .line 77
    :cond_3
    if-nez v1, :cond_4

    .line 78
    .line 79
    iget-object p1, p0, Lmb;->a:Landroid/content/Context;

    .line 80
    .line 81
    invoke-static {p1, v5}, Lfa0;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    .line 82
    .line 83
    .line 84
    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 85
    move-object v1, p1

    .line 86
    :cond_4
    monitor-exit p0

    .line 87
    :goto_2
    if-eqz v1, :cond_5

    .line 88
    .line 89
    new-instance p1, Ll50$a;

    .line 90
    .line 91
    invoke-direct {p1, v1}, Ll50$a;-><init>(Landroid/graphics/Bitmap;)V

    .line 92
    .line 93
    .line 94
    return-object p1

    .line 95
    :cond_5
    invoke-super {p0, v0, p2}, Lmb;->d(Ljava/lang/String;Landroid/util/Pair;)Ljava/io/InputStream;

    .line 96
    .line 97
    .line 98
    move-result-object p1

    .line 99
    return-object p1

    .line 100
    :goto_3
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 101
    throw p1

    .line 102
    :cond_6
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 103
    .line 104
    .line 105
    move-result v0

    .line 106
    if-nez v0, :cond_7

    .line 107
    .line 108
    const-string v0, "__mx__audio__"

    .line 109
    .line 110
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 111
    .line 112
    .line 113
    move-result v0

    .line 114
    if-eqz v0, :cond_7

    .line 115
    .line 116
    const/4 v0, 0x3

    .line 117
    invoke-virtual {p0, v0, p1}, Ll50;->g(ILjava/lang/String;)Ljava/lang/String;

    .line 118
    .line 119
    .line 120
    move-result-object p1

    .line 121
    invoke-virtual {p0, p1}, Ll50;->f(Ljava/lang/String;)V

    .line 122
    .line 123
    .line 124
    invoke-super {p0, p1, p2}, Lmb;->d(Ljava/lang/String;Landroid/util/Pair;)Ljava/io/InputStream;

    .line 125
    .line 126
    .line 127
    move-result-object p1

    .line 128
    return-object p1

    .line 129
    :cond_7
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 130
    .line 131
    .line 132
    move-result v0

    .line 133
    if-nez v0, :cond_8

    .line 134
    .line 135
    const-string v0, "usb:///"

    .line 136
    .line 137
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 138
    .line 139
    .line 140
    move-result v0

    .line 141
    if-eqz v0, :cond_8

    .line 142
    .line 143
    goto :goto_4

    .line 144
    :cond_8
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 145
    .line 146
    .line 147
    move-result v0

    .line 148
    if-nez v0, :cond_9

    .line 149
    .line 150
    const-string v0, "smb://"

    .line 151
    .line 152
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 153
    .line 154
    .line 155
    move-result v0

    .line 156
    if-eqz v0, :cond_9

    .line 157
    .line 158
    :goto_4
    :try_start_3
    invoke-virtual {p0, p1, p2}, Ll50;->i(Ljava/lang/String;Landroid/util/Pair;)Landroid/graphics/Bitmap;

    .line 159
    .line 160
    .line 161
    move-result-object v0

    .line 162
    if-eqz v0, :cond_d

    .line 163
    .line 164
    new-instance v2, Ll50$a;

    .line 165
    .line 166
    invoke-direct {v2, v0}, Ll50$a;-><init>(Landroid/graphics/Bitmap;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 167
    .line 168
    .line 169
    return-object v2

    .line 170
    :cond_9
    sget-boolean v0, Lcom/mxtech/videoplayer/e;->I:Z

    .line 171
    .line 172
    if-nez v0, :cond_a

    .line 173
    .line 174
    goto :goto_7

    .line 175
    :cond_a
    :try_start_4
    const-string v0, ".private"

    .line 176
    .line 177
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 178
    .line 179
    .line 180
    move-result v0

    .line 181
    if-eqz v0, :cond_b

    .line 182
    .line 183
    :goto_5
    const/4 v2, 0x1

    .line 184
    goto :goto_7

    .line 185
    :cond_b
    const-string v0, ".trash"

    .line 186
    .line 187
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 188
    .line 189
    .line 190
    move-result v0

    .line 191
    if-eqz v0, :cond_c

    .line 192
    .line 193
    goto :goto_5

    .line 194
    :cond_c
    invoke-static {}, Lcom/mxtech/media/MediaExtensions;->w()Lcom/mxtech/media/MediaExtensions;

    .line 195
    .line 196
    .line 197
    move-result-object v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 198
    :try_start_5
    invoke-virtual {v0, p1}, Lcom/mxtech/media/MediaExtensions;->i(Ljava/lang/String;)Z

    .line 199
    .line 200
    .line 201
    move-result v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 202
    :try_start_6
    invoke-virtual {v0}, Lcom/mxtech/media/MediaExtensions;->close()V

    .line 203
    .line 204
    .line 205
    move v2, v3

    .line 206
    goto :goto_7

    .line 207
    :catchall_1
    move-exception v0

    .line 208
    goto :goto_6

    .line 209
    :catchall_2
    move-exception v3

    .line 210
    invoke-virtual {v0}, Lcom/mxtech/media/MediaExtensions;->close()V

    .line 211
    .line 212
    .line 213
    throw v3
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 214
    :goto_6
    invoke-static {v0}, Lfy0;->c(Ljava/lang/Throwable;)V

    .line 215
    .line 216
    .line 217
    :goto_7
    if-eqz v2, :cond_d

    .line 218
    .line 219
    :try_start_7
    invoke-virtual {p0, p1, p2}, Ll50;->h(Ljava/lang/String;Landroid/util/Pair;)Landroid/graphics/Bitmap;

    .line 220
    .line 221
    .line 222
    move-result-object v0

    .line 223
    if-eqz v0, :cond_d

    .line 224
    .line 225
    new-instance v2, Ll50$a;

    .line 226
    .line 227
    invoke-direct {v2, v0}, Ll50$a;-><init>(Landroid/graphics/Bitmap;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    .line 228
    .line 229
    .line 230
    return-object v2

    .line 231
    :catchall_3
    :cond_d
    :try_start_8
    invoke-super {p0, p1, p2}, Lmb;->d(Ljava/lang/String;Landroid/util/Pair;)Ljava/io/InputStream;

    .line 232
    .line 233
    .line 234
    move-result-object p1
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0

    .line 235
    return-object p1

    .line 236
    :catch_0
    return-object v1
.end method

.method public final e(Ljava/lang/String;Landroid/util/Pair;)LQl;
    .locals 6

    .line 1
    invoke-virtual {p0, p1}, Lmb;->b(Ljava/lang/String;)Ljava/net/HttpURLConnection;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    .line 6
    .line 7
    .line 8
    move-result p2

    .line 9
    const/4 v0, 0x0

    .line 10
    const/4 v1, 0x0

    .line 11
    :goto_0
    div-int/lit8 v2, p2, 0x64

    .line 12
    .line 13
    const/4 v3, 0x3

    .line 14
    if-ne v2, v3, :cond_0

    .line 15
    .line 16
    const/4 v2, 0x5

    .line 17
    if-ge v1, v2, :cond_0

    .line 18
    .line 19
    const-string v2, "Location"

    .line 20
    .line 21
    invoke-virtual {p1, v2}, Ljava/net/URLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object p1

    .line 25
    invoke-virtual {p0, p1}, Lmb;->b(Ljava/lang/String;)Ljava/net/HttpURLConnection;

    .line 26
    .line 27
    .line 28
    move-result-object p1

    .line 29
    add-int/lit8 v1, v1, 0x1

    .line 30
    .line 31
    goto :goto_0

    .line 32
    :cond_0
    const v1, 0x8000

    .line 33
    .line 34
    .line 35
    :try_start_0
    invoke-virtual {p1}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    .line 36
    .line 37
    .line 38
    move-result-object p2
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 39
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    .line 40
    .line 41
    .line 42
    move-result v0

    .line 43
    const/16 v2, 0xc8

    .line 44
    .line 45
    if-ne v0, v2, :cond_1

    .line 46
    .line 47
    new-instance v0, LQl;

    .line 48
    .line 49
    new-instance v2, Ljava/io/BufferedInputStream;

    .line 50
    .line 51
    invoke-direct {v2, p2, v1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    .line 52
    .line 53
    .line 54
    invoke-virtual {p1}, Ljava/net/URLConnection;->getContentLength()I

    .line 55
    .line 56
    .line 57
    move-result p1

    .line 58
    invoke-direct {v0, v2, p1}, LQl;-><init>(Ljava/io/BufferedInputStream;I)V

    .line 59
    .line 60
    .line 61
    return-object v0

    .line 62
    :cond_1
    invoke-static {p2}, Lif;->c(Ljava/io/Closeable;)V

    .line 63
    .line 64
    .line 65
    new-instance p2, Ljava/io/IOException;

    .line 66
    .line 67
    new-instance v0, Ljava/lang/StringBuilder;

    .line 68
    .line 69
    const-string v1, "Image request failed with response code "

    .line 70
    .line 71
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 72
    .line 73
    .line 74
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    .line 75
    .line 76
    .line 77
    move-result p1

    .line 78
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 79
    .line 80
    .line 81
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 82
    .line 83
    .line 84
    move-result-object p1

    .line 85
    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 86
    .line 87
    .line 88
    throw p2

    .line 89
    :catch_0
    move-exception v2

    .line 90
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    .line 91
    .line 92
    .line 93
    move-result-object p1

    .line 94
    new-array v3, v1, [B

    .line 95
    .line 96
    :goto_1
    :try_start_1
    invoke-virtual {p1, v3, v0, v1}, Ljava/io/InputStream;->read([BII)I

    .line 97
    .line 98
    .line 99
    move-result v4
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 100
    const/4 v5, -0x1

    .line 101
    if-eq v4, v5, :cond_2

    .line 102
    .line 103
    goto :goto_1

    .line 104
    :catch_1
    :cond_2
    invoke-static {p1}, Lif;->c(Ljava/io/Closeable;)V

    .line 105
    .line 106
    .line 107
    goto :goto_2

    .line 108
    :catchall_0
    move-exception p2

    .line 109
    invoke-static {p1}, Lif;->c(Ljava/io/Closeable;)V

    .line 110
    .line 111
    .line 112
    throw p2

    .line 113
    :goto_2
    const/16 p1, 0x194

    .line 114
    .line 115
    if-ne p2, p1, :cond_3

    .line 116
    .line 117
    new-instance p1, Lcom/mxtech/videoplayer/utils/ImageNotFoundException;

    .line 118
    .line 119
    invoke-direct {p1}, Lcom/mxtech/videoplayer/utils/ImageNotFoundException;-><init>()V

    .line 120
    .line 121
    .line 122
    throw p1

    .line 123
    :cond_3
    throw v2
.end method

.method public final declared-synchronized f(Ljava/lang/String;)V
    .locals 3

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-object v0, p0, Lmb;->a:Landroid/content/Context;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 3
    .line 4
    if-nez v0, :cond_0

    .line 5
    .line 6
    monitor-exit p0

    .line 7
    return-void

    .line 8
    :cond_0
    const/4 v1, 0x0

    .line 9
    :try_start_1
    new-instance v2, Landroid/media/MediaMetadataRetriever;

    .line 10
    .line 11
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 12
    .line 13
    .line 14
    :try_start_2
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    .line 15
    .line 16
    .line 17
    move-result-object p1

    .line 18
    invoke-virtual {v2, v0, p1}, Landroid/media/MediaMetadataRetriever;->setDataSource(Landroid/content/Context;Landroid/net/Uri;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 19
    .line 20
    .line 21
    :try_start_3
    invoke-virtual {v2}, Landroid/media/MediaMetadataRetriever;->release()V

    .line 22
    .line 23
    .line 24
    goto :goto_1

    .line 25
    :catchall_0
    nop

    .line 26
    move-object v1, v2

    .line 27
    goto :goto_0

    .line 28
    :catchall_1
    nop

    .line 29
    :goto_0
    if-eqz v1, :cond_1

    .line 30
    .line 31
    invoke-virtual {v1}, Landroid/media/MediaMetadataRetriever;->release()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 32
    .line 33
    .line 34
    :catchall_2
    :cond_1
    :goto_1
    monitor-exit p0

    .line 35
    return-void

    .line 36
    :catchall_3
    move-exception p1

    .line 37
    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 38
    throw p1
.end method

.method public final declared-synchronized g(ILjava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 1
    monitor-enter p0

    .line 2
    const/4 v0, 0x1

    .line 3
    const/4 v1, 0x0

    .line 4
    if-ne p1, v0, :cond_0

    .line 5
    .line 6
    :try_start_0
    const-string p1, "__mx__apk__"

    .line 7
    .line 8
    invoke-virtual {p2, p1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    .line 9
    .line 10
    .line 11
    move-result p1

    .line 12
    invoke-virtual {p2, v1, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 16
    monitor-exit p0

    .line 17
    return-object p1

    .line 18
    :catchall_0
    move-exception p1

    .line 19
    goto :goto_0

    .line 20
    :cond_0
    const/4 v0, 0x3

    .line 21
    if-ne p1, v0, :cond_1

    .line 22
    .line 23
    :try_start_1
    const-string p1, "__mx__audio__"

    .line 24
    .line 25
    invoke-virtual {p2, p1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    .line 26
    .line 27
    .line 28
    move-result p1

    .line 29
    invoke-virtual {p2, v1, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 33
    monitor-exit p0

    .line 34
    return-object p1

    .line 35
    :goto_0
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 36
    throw p1

    .line 37
    :cond_1
    monitor-exit p0

    .line 38
    return-object p2
.end method

.method public final declared-synchronized h(Ljava/lang/String;Landroid/util/Pair;)Landroid/graphics/Bitmap;
    .locals 5

    .line 1
    monitor-enter p0

    .line 2
    const-wide/16 v0, 0x1388

    .line 3
    .line 4
    :try_start_0
    invoke-static {p1, p2}, Lcom/ds/player/MkvMediaHelper;->extractEmbeddedCoverBitmap(Ljava/lang/String;Ljava/lang/Object;)Landroid/graphics/Bitmap;

    move-result-object v2

    if-eqz v2, :cond_ds_h_fallback

    monitor-exit p0

    return-object v2

    :cond_ds_h_fallback
    iget-object v2, p0, Ll50;->d:LqX;

    .line 5
    .line 6
    invoke-virtual {v2, p1}, LqX;->c(Ljava/lang/String;)Luy;

    .line 7
    .line 8
    .line 9
    move-result-object p1

    .line 10
    sget v2, Lcom/mxtech/videoplayer/L;->f:I

    .line 11
    .line 12
    sget v3, Lcom/mxtech/videoplayer/L;->g:I

    .line 13
    .line 14
    instance-of v4, p2, Landroid/util/Pair;

    .line 15
    .line 16
    if-eqz v4, :cond_0

    .line 17
    .line 18
    iget-object v2, p2, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 19
    .line 20
    check-cast v2, Ljava/lang/Integer;

    .line 21
    .line 22
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 23
    .line 24
    .line 25
    move-result v2

    .line 26
    iget-object p2, p2, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 27
    .line 28
    check-cast p2, Ljava/lang/Integer;

    .line 29
    .line 30
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    .line 31
    .line 32
    .line 33
    move-result v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 34
    goto :goto_0

    .line 35
    :catchall_0
    move-exception p1

    .line 36
    goto :goto_1

    .line 37
    :cond_0
    :goto_0
    :try_start_1
    invoke-virtual {p1, v2, v3}, Luy;->V(II)Landroid/graphics/Bitmap;

    .line 38
    .line 39
    .line 40
    move-result-object p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 41
    :try_start_2
    invoke-virtual {p1}, Luy;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 42
    .line 43
    .line 44
    :try_start_3
    iget-object p1, p0, Ll50;->d:LqX;

    .line 45
    .line 46
    iget-object v2, p1, LqX;->q:Landroid/os/Handler;

    .line 47
    .line 48
    invoke-virtual {v2, p1, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 49
    .line 50
    .line 51
    monitor-exit p0

    .line 52
    return-object p2

    .line 53
    :catchall_1
    move-exception p1

    .line 54
    goto :goto_2

    .line 55
    :catchall_2
    move-exception p2

    .line 56
    :try_start_4
    invoke-virtual {p1}, Luy;->close()V

    .line 57
    .line 58
    .line 59
    throw p2
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 60
    :goto_1
    :try_start_5
    iget-object p2, p0, Ll50;->d:LqX;

    .line 61
    .line 62
    iget-object v2, p2, LqX;->q:Landroid/os/Handler;

    .line 63
    .line 64
    invoke-virtual {v2, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 65
    .line 66
    .line 67
    throw p1

    .line 68
    :catch_0
    iget-object p1, p0, Ll50;->d:LqX;

    .line 69
    .line 70
    iget-object p2, p1, LqX;->q:Landroid/os/Handler;

    .line 71
    .line 72
    invoke-virtual {p2, p1, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 73
    .line 74
    .line 75
    monitor-exit p0

    .line 76
    const/4 p1, 0x0

    .line 77
    return-object p1

    .line 78
    :goto_2
    :try_start_6
    monitor-exit p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 79
    throw p1
.end method

.method public final declared-synchronized i(Ljava/lang/String;Landroid/util/Pair;)Landroid/graphics/Bitmap;
    .locals 6

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    invoke-static {p1, p2}, Lcom/ds/player/MkvMediaHelper;->extractEmbeddedCoverBitmap(Ljava/lang/String;Ljava/lang/Object;)Landroid/graphics/Bitmap;

    move-result-object v2

    if-eqz v2, :cond_ds_i_fallback

    monitor-exit p0

    return-object v2

    :cond_ds_i_fallback
    sget v0, Lcom/mxtech/videoplayer/L;->f:I

    .line 3
    .line 4
    sget v1, Lcom/mxtech/videoplayer/L;->g:I

    .line 5
    .line 6
    instance-of v2, p2, Landroid/util/Pair;

    .line 7
    .line 8
    if-eqz v2, :cond_0

    .line 9
    .line 10
    iget-object v0, p2, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 11
    .line 12
    check-cast v0, Ljava/lang/Integer;

    .line 13
    .line 14
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 15
    .line 16
    .line 17
    move-result v0

    .line 18
    iget-object p2, p2, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 19
    .line 20
    check-cast p2, Ljava/lang/Integer;

    .line 21
    .line 22
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    .line 23
    .line 24
    .line 25
    move-result v1

    .line 26
    :cond_0
    move v2, v0

    .line 27
    move v3, v1

    .line 28
    goto :goto_0

    .line 29
    :catchall_0
    move-exception p1

    .line 30
    goto :goto_1

    .line 31
    :goto_0
    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/mxtech/media/MediaReader;->native_create(Ljava/lang/String;Z)J

    .line 33
    .line 34
    .line 35
    move-result-wide p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 36
    const/4 v4, 0x5

    .line 37
    const/4 v5, 0x1

    .line 38
    move-wide v0, p1

    .line 39
    :try_start_1
    invoke-static/range {v0 .. v5}, Lcom/mxtech/media/MediaReader;->extractThumb(JIIIZ)Landroid/graphics/Bitmap;

    .line 40
    .line 41
    .line 42
    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 43
    :try_start_2
    invoke-static {p1, p2}, Lcom/mxtech/media/MediaReader;->native_release(J)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 44
    .line 45
    .line 46
    monitor-exit p0

    .line 47
    return-object v0

    .line 48
    :catchall_1
    move-exception v0

    .line 49
    :try_start_3
    invoke-static {p1, p2}, Lcom/mxtech/media/MediaReader;->native_release(J)V

    .line 50
    .line 51
    .line 52
    throw v0
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 53
    :goto_1
    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 54
    throw p1

    .line 55
    :catch_0
    monitor-exit p0

    .line 56
    const/4 p1, 0x0

    .line 57
    return-object p1
.end method
