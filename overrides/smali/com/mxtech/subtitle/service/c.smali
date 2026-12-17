.class public final Lcom/mxtech/subtitle/service/c;
.super Lcom/mxtech/subtitle/service/b;
.source "RestOpenSubtitles.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mxtech/subtitle/service/c$a;
    }
.end annotation


# static fields
.field public static final m:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    const-string v0, "User-Agent"

    .line 2
    .line 3
    const-string v1, "MX Player v1"

    .line 4
    .line 5
    filled-new-array {v0, v1}, [Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    sput-object v0, Lcom/mxtech/subtitle/service/c;->m:[Ljava/lang/String;

    .line 10
    .line 11
    return-void
.end method

.method public static G(LPW;Ljava/lang/String;)[Lbu0;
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
    if-eqz v0, :cond_0

    .line 7
    .line 8
    new-array p0, v1, [Lbu0;

    .line 9
    .line 10
    goto/16 :goto_2

    .line 11
    .line 12
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    .line 13
    .line 14
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 15
    .line 16
    .line 17
    :try_start_0
    new-instance v2, Ljava/util/HashSet;

    .line 18
    .line 19
    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 20
    .line 21
    .line 22
    new-instance v3, Lorg/json/JSONArray;

    .line 23
    .line 24
    invoke-direct {v3, p1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 25
    .line 26
    .line 27
    :goto_0
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    .line 28
    .line 29
    .line 30
    move-result p1

    .line 31
    if-ge v1, p1, :cond_4

    .line 32
    .line 33
    invoke-virtual {v3, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    .line 34
    .line 35
    .line 36
    move-result-object p1

    .line 37
    if-nez p1, :cond_1

    .line 38
    .line 39
    goto :goto_1

    .line 40
    :cond_1
    new-instance v4, Lbu0;

    .line 41
    .line 42
    invoke-direct {v4}, Lbu0;-><init>()V

    .line 43
    .line 44
    .line 45
    const-string v5, "opensubtitles.org"

    .line 46
    .line 47
    iput-object v5, v4, Lbu0;->d:Ljava/lang/String;

    .line 48
    .line 49
    const-string v5, "SubFileName"

    .line 50
    .line 51
    invoke-virtual {p1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 52
    .line 53
    .line 54
    move-result-object v5

    .line 55
    iput-object v5, v4, Lbu0;->n:Ljava/lang/String;

    .line 56
    .line 57
    iput-object p0, v4, Lbu0;->e:LPW;

    .line 58
    .line 59
    const-string v5, "IDSubtitleFile"

    .line 60
    .line 61
    invoke-virtual {p1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 62
    .line 63
    .line 64
    move-result-object v5

    .line 65
    iput-object v5, v4, Lbu0;->y:Ljava/lang/String;

    .line 66
    .line 67
    const-string v5, "SubLanguageID"

    .line 68
    .line 69
    invoke-virtual {p1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 70
    .line 71
    .line 72
    move-result-object v5

    .line 73
    invoke-static {v5}, Lcom/mxtech/subtitle/service/b;->D(Ljava/lang/String;)Ljava/util/Locale;

    .line 74
    .line 75
    .line 76
    move-result-object v5

    .line 77
    iput-object v5, v4, Lbu0;->p:Ljava/util/Locale;

    .line 78
    .line 79
    const-string v5, "SubDownloadLink"

    .line 80
    .line 81
    const/4 v6, 0x0

    .line 82
    invoke-virtual {p1, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 83
    .line 84
    .line 85
    move-result-object v5

    .line 86
    iput-object v5, v4, Lbu0;->x:Ljava/lang/String;

    .line 87
    .line 88
    const-string v5, "SubRating"

    .line 89
    .line 90
    invoke-virtual {p1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 91
    .line 92
    .line 93
    move-result-object v5

    .line 94
    invoke-static {v5}, Lcom/mxtech/subtitle/service/b;->v(Ljava/lang/Object;)D

    .line 95
    .line 96
    .line 97
    move-result-wide v5

    .line 98
    iput-wide v5, v4, Lbu0;->r:D

    .line 99
    .line 100
    const-string v5, "Score"

    .line 101
    .line 102
    const-wide/16 v6, 0x0

    .line 103
    .line 104
    invoke-virtual {p1, v5, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    .line 105
    .line 106
    .line 107
    move-result-wide v5

    .line 108
    iput-wide v5, v4, Lbu0;->t:D

    .line 109
    .line 110
    const-string v5, "SubSize"

    .line 111
    .line 112
    invoke-virtual {p1, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    .line 113
    .line 114
    .line 115
    move-result p1

    .line 116
    iput p1, v4, Lbu0;->q:I

    .line 117
    .line 118
    iget-object p1, v4, Lbu0;->x:Ljava/lang/String;

    .line 119
    .line 120
    if-eqz p1, :cond_3

    .line 121
    .line 122
    invoke-virtual {v2, p1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    .line 123
    .line 124
    .line 125
    move-result p1

    .line 126
    if-eqz p1, :cond_2

    .line 127
    .line 128
    goto :goto_1

    .line 129
    :cond_2
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 130
    .line 131
    .line 132
    iget-object p1, v4, Lbu0;->x:Ljava/lang/String;

    .line 133
    .line 134
    invoke-virtual {v2, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 135
    .line 136
    .line 137
    :cond_3
    :goto_1
    add-int/lit8 v1, v1, 0x1

    .line 138
    .line 139
    goto :goto_0

    .line 140
    :catch_0
    :cond_4
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 141
    .line 142
    .line 143
    move-result p0

    .line 144
    new-array p0, p0, [Lbu0;

    .line 145
    .line 146
    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 147
    .line 148
    .line 149
    move-result-object p0

    .line 150
    check-cast p0, [Lbu0;

    .line 151
    .line 152
    :goto_2
    return-object p0
.end method

.method public static H(Landroid/net/Uri$Builder;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 1
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_1

    .line 6
    .line 7
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    goto :goto_0

    .line 14
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    .line 15
    .line 16
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 17
    .line 18
    .line 19
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 20
    .line 21
    .line 22
    const-string p1, "-"

    .line 23
    .line 24
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 25
    .line 26
    .line 27
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 28
    .line 29
    .line 30
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 31
    .line 32
    .line 33
    move-result-object p1

    .line 34
    invoke-static {p1}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object p1

    .line 38
    invoke-virtual {p0, p1}, Landroid/net/Uri$Builder;->appendEncodedPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 39
    .line 40
    .line 41
    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public final E([LPW;[Ljava/util/Locale;Ljava/lang/String;)[Lbu0;
    .locals 17

    .line 1
    move-object/from16 v0, p1

    .line 2
    .line 3
    move-object/from16 v1, p2

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    if-eqz v0, :cond_15

    .line 7
    .line 8
    array-length v3, v0

    .line 9
    if-gtz v3, :cond_0

    .line 10
    .line 11
    goto/16 :goto_b

    .line 12
    .line 13
    :cond_0
    aget-object v0, v0, v2

    .line 14
    .line 15
    new-instance v3, Ljava/util/ArrayList;

    .line 16
    .line 17
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 18
    .line 19
    .line 20
    const/4 v4, 0x0

    .line 21
    const/4 v5, 0x1

    .line 22
    new-array v5, v5, [Ljava/lang/Exception;

    .line 23
    .line 24
    aput-object v4, v5, v2

    .line 25
    .line 26
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 27
    .line 28
    .line 29
    move-result v6

    .line 30
    sget-object v7, Lcom/mxtech/subtitle/service/c;->m:[Ljava/lang/String;

    .line 31
    .line 32
    if-eqz v6, :cond_14

    .line 33
    .line 34
    new-instance v6, Ljava/util/ArrayList;

    .line 35
    .line 36
    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 37
    .line 38
    .line 39
    const-string v8, "https://rest.opensubtitles.org/search"

    .line 40
    .line 41
    invoke-static {v8}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    .line 42
    .line 43
    .line 44
    move-result-object v9

    .line 45
    invoke-virtual {v9}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    .line 46
    .line 47
    .line 48
    move-result-object v9

    .line 49
    invoke-virtual {v0}, LPW;->f()Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object v10

    .line 53
    invoke-virtual {v0}, LPW;->g()J

    .line 54
    .line 55
    .line 56
    move-result-wide v11

    .line 57
    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 58
    .line 59
    .line 60
    move-result v13

    .line 61
    const-string v14, "sublanguageid"

    .line 62
    .line 63
    if-nez v13, :cond_3

    .line 64
    .line 65
    const-wide/16 v15, 0x0

    .line 66
    .line 67
    cmp-long v13, v11, v15

    .line 68
    .line 69
    if-lez v13, :cond_3

    .line 70
    .line 71
    const-string v13, "moviebytesize"

    .line 72
    .line 73
    invoke-static {v11, v12}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    .line 74
    .line 75
    .line 76
    move-result-object v11

    .line 77
    invoke-static {v9, v13, v11}, Lcom/mxtech/subtitle/service/c;->H(Landroid/net/Uri$Builder;Ljava/lang/String;Ljava/lang/String;)V

    .line 78
    .line 79
    .line 80
    const-string v11, "moviehash"

    .line 81
    .line 82
    invoke-static {v9, v11, v10}, Lcom/mxtech/subtitle/service/c;->H(Landroid/net/Uri$Builder;Ljava/lang/String;Ljava/lang/String;)V

    .line 83
    .line 84
    .line 85
    if-eqz v1, :cond_2

    .line 86
    .line 87
    array-length v10, v1

    .line 88
    if-gtz v10, :cond_1

    .line 89
    .line 90
    goto :goto_0

    .line 91
    :cond_1
    aget-object v10, v1, v2

    .line 92
    .line 93
    goto :goto_1

    .line 94
    :cond_2
    :goto_0
    move-object v10, v4

    .line 95
    :goto_1
    invoke-static {v10}, Lcom/mxtech/subtitle/service/b;->z(Ljava/util/Locale;)Ljava/lang/String;

    .line 96
    .line 97
    .line 98
    move-result-object v10

    .line 99
    invoke-static {v9, v14, v10}, Lcom/mxtech/subtitle/service/c;->H(Landroid/net/Uri$Builder;Ljava/lang/String;Ljava/lang/String;)V

    .line 100
    .line 101
    .line 102
    invoke-virtual {v9}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    .line 103
    .line 104
    .line 105
    move-result-object v9

    .line 106
    invoke-virtual {v9}, Landroid/net/Uri;->toString()Ljava/lang/String;

    .line 107
    .line 108
    .line 109
    move-result-object v9

    .line 110
    goto :goto_2

    .line 111
    :cond_3
    move-object v9, v4

    .line 112
    :goto_2
    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 113
    .line 114
    .line 115
    move-result v10

    .line 116
    if-nez v10, :cond_4

    .line 117
    .line 118
    invoke-virtual {v6, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 119
    .line 120
    .line 121
    :cond_4
    invoke-static {v8}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    .line 122
    .line 123
    .line 124
    move-result-object v9

    .line 125
    invoke-virtual {v9}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    .line 126
    .line 127
    .line 128
    move-result-object v9

    .line 129
    invoke-static/range {p3 .. p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 130
    .line 131
    .line 132
    move-result v10

    .line 133
    if-nez v10, :cond_7

    .line 134
    .line 135
    const-string v10, "query"

    .line 136
    .line 137
    move-object/from16 v11, p3

    .line 138
    .line 139
    invoke-static {v9, v10, v11}, Lcom/mxtech/subtitle/service/c;->H(Landroid/net/Uri$Builder;Ljava/lang/String;Ljava/lang/String;)V

    .line 140
    .line 141
    .line 142
    if-eqz v1, :cond_6

    .line 143
    .line 144
    array-length v10, v1

    .line 145
    if-gtz v10, :cond_5

    .line 146
    .line 147
    goto :goto_3

    .line 148
    :cond_5
    aget-object v10, v1, v2

    .line 149
    .line 150
    goto :goto_4

    .line 151
    :cond_6
    :goto_3
    move-object v10, v4

    .line 152
    :goto_4
    invoke-static {v10}, Lcom/mxtech/subtitle/service/b;->z(Ljava/util/Locale;)Ljava/lang/String;

    .line 153
    .line 154
    .line 155
    move-result-object v10

    .line 156
    invoke-static {v9, v14, v10}, Lcom/mxtech/subtitle/service/c;->H(Landroid/net/Uri$Builder;Ljava/lang/String;Ljava/lang/String;)V

    .line 157
    .line 158
    .line 159
    invoke-virtual {v9}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    .line 160
    .line 161
    .line 162
    move-result-object v9

    .line 163
    invoke-virtual {v9}, Landroid/net/Uri;->toString()Ljava/lang/String;

    .line 164
    .line 165
    .line 166
    move-result-object v9

    .line 167
    goto :goto_5

    .line 168
    :cond_7
    move-object v9, v4

    .line 169
    :goto_5
    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 170
    .line 171
    .line 172
    move-result v10

    .line 173
    if-nez v10, :cond_8

    .line 174
    .line 175
    invoke-virtual {v6, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 176
    .line 177
    .line 178
    :cond_8
    invoke-static {v8}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    .line 179
    .line 180
    .line 181
    move-result-object v8

    .line 182
    invoke-virtual {v8}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    .line 183
    .line 184
    .line 185
    move-result-object v8

    .line 186
    iget-object v9, v0, LPW;->e:Ljava/lang/String;

    .line 187
    .line 188
    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 189
    .line 190
    .line 191
    move-result v10

    .line 192
    if-nez v10, :cond_b

    .line 193
    .line 194
    const-string v10, "tag"

    .line 195
    .line 196
    invoke-static {v8, v10, v9}, Lcom/mxtech/subtitle/service/c;->H(Landroid/net/Uri$Builder;Ljava/lang/String;Ljava/lang/String;)V

    .line 197
    .line 198
    .line 199
    if-eqz v1, :cond_a

    .line 200
    .line 201
    array-length v9, v1

    .line 202
    if-gtz v9, :cond_9

    .line 203
    .line 204
    goto :goto_6

    .line 205
    :cond_9
    aget-object v4, v1, v2

    .line 206
    .line 207
    :cond_a
    :goto_6
    invoke-static {v4}, Lcom/mxtech/subtitle/service/b;->z(Ljava/util/Locale;)Ljava/lang/String;

    .line 208
    .line 209
    .line 210
    move-result-object v1

    .line 211
    invoke-static {v8, v14, v1}, Lcom/mxtech/subtitle/service/c;->H(Landroid/net/Uri$Builder;Ljava/lang/String;Ljava/lang/String;)V

    .line 212
    .line 213
    .line 214
    invoke-virtual {v8}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    .line 215
    .line 216
    .line 217
    move-result-object v1

    .line 218
    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    .line 219
    .line 220
    .line 221
    move-result-object v4

    .line 222
    :cond_b
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 223
    .line 224
    .line 225
    move-result v1

    .line 226
    if-nez v1, :cond_c

    .line 227
    .line 228
    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 229
    .line 230
    .line 231
    :cond_c
    new-instance v1, Ljava/util/concurrent/CountDownLatch;

    .line 232
    .line 233
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    .line 234
    .line 235
    .line 236
    move-result v4

    .line 237
    invoke-direct {v1, v4}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 238
    .line 239
    .line 240
    invoke-virtual {v6}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 241
    .line 242
    .line 243
    move-result-object v4

    .line 244
    :goto_7
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    .line 245
    .line 246
    .line 247
    move-result v6

    .line 248
    if-eqz v6, :cond_d

    .line 249
    .line 250
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 251
    .line 252
    .line 253
    move-result-object v6

    .line 254
    check-cast v6, Ljava/lang/String;

    .line 255
    .line 256
    new-instance v8, Lcom/mxtech/subtitle/service/c$a;

    .line 257
    .line 258
    new-instance v9, Lmq;

    .line 259
    .line 260
    invoke-direct {v9, v5, v3, v1}, Lmq;-><init>(Ljava/lang/Object;Ljava/io/Serializable;Ljava/lang/Object;)V

    .line 261
    .line 262
    .line 263
    invoke-direct {v8}, Landroid/os/AsyncTask;-><init>()V

    .line 264
    .line 265
    .line 266
    iput-object v6, v8, Lcom/mxtech/subtitle/service/c$a;->d:Ljava/lang/String;

    .line 267
    .line 268
    iput-object v0, v8, Lcom/mxtech/subtitle/service/c$a;->e:LPW;

    .line 269
    .line 270
    iput-object v7, v8, Lcom/mxtech/subtitle/service/c$a;->k:[Ljava/lang/String;

    .line 271
    .line 272
    iput-object v9, v8, Lcom/mxtech/subtitle/service/c$a;->n:Lmq;

    .line 273
    .line 274
    invoke-static {}, LqV;->d()Ljava/util/concurrent/ExecutorService;

    .line 275
    .line 276
    .line 277
    move-result-object v6

    .line 278
    new-array v9, v2, [Ljava/lang/Void;

    .line 279
    .line 280
    invoke-virtual {v8, v6, v9}, Landroid/os/AsyncTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 281
    .line 282
    .line 283
    goto :goto_7

    .line 284
    :cond_d
    :try_start_0
    invoke-virtual {v1}, Ljava/util/concurrent/CountDownLatch;->await()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 285
    .line 286
    .line 287
    goto :goto_8

    .line 288
    :catch_0
    nop

    .line 289
    :goto_8
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 290
    .line 291
    .line 292
    move-result v0

    .line 293
    if-gtz v0, :cond_13

    .line 294
    .line 295
    aget-object v0, v5, v2

    .line 296
    .line 297
    if-nez v0, :cond_e

    .line 298
    .line 299
    goto :goto_a

    .line 300
    :cond_e
    instance-of v1, v0, Ljava/net/UnknownHostException;

    .line 301
    .line 302
    if-nez v1, :cond_12

    .line 303
    .line 304
    instance-of v1, v0, Lcom/m/x/player/pandora/box/StatusCodeException;

    .line 305
    .line 306
    if-eqz v1, :cond_11

    .line 307
    .line 308
    check-cast v0, Lcom/m/x/player/pandora/box/StatusCodeException;

    .line 309
    .line 310
    const/16 v1, 0x191

    .line 311
    .line 312
    iget v0, v0, Lcom/m/x/player/pandora/box/StatusCodeException;->d:I

    .line 313
    .line 314
    if-eq v0, v1, :cond_10

    .line 315
    .line 316
    const/16 v1, 0x193

    .line 317
    .line 318
    if-ne v0, v1, :cond_f

    .line 319
    .line 320
    goto :goto_9

    .line 321
    :cond_f
    new-instance v0, Lcom/mxtech/subtitle/service/SubtitleService$ServerException;

    .line 322
    .line 323
    aget-object v1, v5, v2

    .line 324
    .line 325
    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    .line 326
    .line 327
    .line 328
    throw v0

    .line 329
    :cond_10
    :goto_9
    new-instance v0, Lcom/mxtech/subtitle/service/SubtitleService$UnauthorizedException;

    .line 330
    .line 331
    invoke-direct {v0}, Lcom/mxtech/subtitle/service/SubtitleService$UnauthorizedException;-><init>()V

    .line 332
    .line 333
    .line 334
    throw v0

    .line 335
    :cond_11
    new-instance v0, Lcom/mxtech/subtitle/service/SubtitleService$NetworkException;

    .line 336
    .line 337
    aget-object v1, v5, v2

    .line 338
    .line 339
    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    .line 340
    .line 341
    .line 342
    throw v0

    .line 343
    :cond_12
    new-instance v0, Lcom/mxtech/subtitle/service/SubtitleService$NoNetworkException;

    .line 344
    .line 345
    aget-object v1, v5, v2

    .line 346
    .line 347
    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    .line 348
    .line 349
    .line 350
    throw v0

    .line 351
    :cond_13
    :goto_a
    new-instance v0, Ljava/util/HashSet;

    .line 352
    .line 353
    invoke-direct {v0, v3}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 354
    .line 355
    .line 356
    invoke-virtual {v0}, Ljava/util/HashSet;->size()I

    .line 357
    .line 358
    .line 359
    move-result v1

    .line 360
    new-array v1, v1, [Lbu0;

    .line 361
    .line 362
    invoke-virtual {v0, v1}, Ljava/util/AbstractCollection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 363
    .line 364
    .line 365
    move-result-object v0

    .line 366
    check-cast v0, [Lbu0;

    .line 367
    .line 368
    goto :goto_c

    .line 369
    :cond_14
    const/4 v0, 0x4

    .line 370
    new-array v0, v0, [Ljava/lang/String;

    .line 371
    .line 372
    const/4 v1, 0x2

    .line 373
    invoke-static {v7, v2, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 374
    .line 375
    .line 376
    const-string v2, "Authorization"

    .line 377
    .line 378
    aput-object v2, v0, v1

    .line 379
    .line 380
    invoke-static {v4}, Ll60;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 381
    .line 382
    .line 383
    throw v4

    .line 384
    :cond_15
    :goto_b
    new-array v0, v2, [Lbu0;

    .line 385
    .line 386
    :goto_c
    return-object v0
.end method
