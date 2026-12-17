.class public final LFX$c;
.super Landroid/os/HandlerThread;
.source "MediaLoader.java"

# interfaces
.implements LFX$j;
.implements Landroid/os/MessageQueue$IdleHandler;
.implements LUW$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LFX;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "c"
.end annotation


# instance fields
.field public final d:Landroid/os/Handler;

.field public e:Z

.field public k:Luy;

.field public n:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "LFX$i;",
            ">;"
        }
    .end annotation
.end field

.field public p:Lcom/mxtech/media/service/a;

.field public q:Z

.field public final synthetic r:LFX;


# direct methods
.method public constructor <init>(LFX;)V
    .locals 1

    .line 1
    iput-object p1, p0, LFX$c;->r:LFX;

    .line 2
    .line 3
    const-string p1, "MX.Loader.Heavy"

    .line 4
    .line 5
    invoke-direct {p0, p1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {p0}, Ljava/lang/Thread;->start()V

    .line 9
    .line 10
    .line 11
    new-instance p1, Landroid/os/Handler;

    .line 12
    .line 13
    invoke-virtual {p0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 18
    .line 19
    .line 20
    iput-object p1, p0, LFX$c;->d:Landroid/os/Handler;

    .line 21
    .line 22
    return-void
.end method


# virtual methods
.method public final a(LUW$e;Lcom/mxtech/media/directory/MediaDirectory;)V
    .locals 1

    .line 1
    :try_start_0
    invoke-static {}, LSW;->p()LSW;

    .line 2
    .line 3
    .line 4
    move-result-object p1
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 5
    :try_start_1
    invoke-virtual {p1, p2}, LSW;->f(Lcom/mxtech/media/directory/MediaDirectory;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 6
    .line 7
    .line 8
    goto :goto_0

    .line 9
    :catchall_0
    move-exception p2

    .line 10
    :try_start_2
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 11
    .line 12
    .line 13
    throw p2
    :try_end_2
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_2 .. :try_end_2} :catch_0

    .line 14
    :catch_0
    move-exception p1

    .line 15
    const-string p2, "MX.Loader.Heavy"

    .line 16
    .line 17
    const-string v0, ""

    .line 18
    .line 19
    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 20
    .line 21
    .line 22
    :goto_0
    return-void
.end method

.method public final b(LFX$f;)V
    .locals 17
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "InlinedApi"
        }
    .end annotation

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v2, p1

    .line 4
    .line 5
    const-string v0, "Can\'t decode "

    .line 6
    .line 7
    iget-object v3, v2, LFX$f;->D:Lcom/mxtech/media/directory/MediaFile;

    .line 8
    .line 9
    invoke-virtual {v3}, Lcom/mxtech/media/directory/MediaFile;->f()J

    .line 10
    .line 11
    .line 12
    move-result-wide v3

    .line 13
    const-wide/16 v5, 0x0

    .line 14
    .line 15
    const/4 v7, 0x7

    .line 16
    const/4 v8, 0x1

    .line 17
    const/4 v9, 0x0

    .line 18
    cmp-long v10, v3, v5

    .line 19
    .line 20
    if-lez v10, :cond_0

    .line 21
    .line 22
    const/4 v3, 0x1

    .line 23
    goto :goto_0

    .line 24
    :cond_0
    const-string v3, "MX.Loader.Heavy"

    .line 25
    .line 26
    new-instance v4, Ljava/lang/StringBuilder;

    .line 27
    .line 28
    const-string v5, "Skip missing file "

    .line 29
    .line 30
    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 31
    .line 32
    .line 33
    iget-object v5, v2, LFX$f;->D:Lcom/mxtech/media/directory/MediaFile;

    .line 34
    .line 35
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 36
    .line 37
    .line 38
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object v4

    .line 42
    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 43
    .line 44
    .line 45
    iput v9, v2, LFX$f;->C:I

    .line 46
    .line 47
    iput v7, v2, LFX$h;->k:I

    .line 48
    .line 49
    const/4 v3, 0x0

    .line 50
    :goto_0
    iget v4, v2, LFX$f;->C:I

    .line 51
    .line 52
    and-int/lit8 v4, v4, 0x4

    .line 53
    .line 54
    const/4 v5, 0x0

    .line 55
    const/4 v6, 0x2

    .line 56
    if-eqz v4, :cond_3

    .line 57
    .line 58
    iget v4, v2, LFX$h;->k:I

    .line 59
    .line 60
    or-int/lit8 v4, v4, 0x4

    .line 61
    .line 62
    iput v4, v2, LFX$h;->k:I

    .line 63
    .line 64
    :try_start_0
    iget-object v4, v2, LFX$f;->E:Lcom/mxtech/media/directory/MediaFile;

    .line 65
    .line 66
    iget-object v4, v4, Lcom/mxtech/media/directory/MediaFile;->d:Ljava/lang/String;

    .line 67
    .line 68
    invoke-static {v4, v5}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 69
    .line 70
    .line 71
    move-result-object v4

    .line 72
    if-eqz v4, :cond_2

    .line 73
    .line 74
    sget v0, Lcom/mxtech/videoplayer/L;->f:I

    .line 75
    .line 76
    sget v10, Lcom/mxtech/videoplayer/L;->g:I

    .line 77
    .line 78
    invoke-static {v4, v0, v10, v6}, LDN0;->t(Landroid/graphics/Bitmap;III)Landroid/graphics/Bitmap;

    .line 79
    .line 80
    .line 81
    move-result-object v4
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_1

    .line 82
    if-eqz v4, :cond_1

    .line 83
    .line 84
    :try_start_1
    iget v0, v2, LFX$f;->C:I

    .line 85
    .line 86
    and-int/lit8 v0, v0, -0x7

    .line 87
    .line 88
    iput v0, v2, LFX$f;->C:I
    :try_end_1
    .catch Ljava/lang/OutOfMemoryError; {:try_start_1 .. :try_end_1} :catch_0

    .line 89
    .line 90
    const/4 v0, 0x1

    .line 91
    goto :goto_2

    .line 92
    :catch_0
    move-exception v0

    .line 93
    goto :goto_3

    .line 94
    :cond_1
    :goto_1
    const/4 v0, 0x0

    .line 95
    goto :goto_2

    .line 96
    :catch_1
    move-exception v0

    .line 97
    move-object v4, v5

    .line 98
    goto :goto_3

    .line 99
    :cond_2
    :try_start_2
    const-string v4, "MX.Loader.Heavy"

    .line 100
    .line 101
    new-instance v10, Ljava/lang/StringBuilder;

    .line 102
    .line 103
    invoke-direct {v10, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 104
    .line 105
    .line 106
    iget-object v0, v2, LFX$f;->E:Lcom/mxtech/media/directory/MediaFile;

    .line 107
    .line 108
    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 109
    .line 110
    .line 111
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 112
    .line 113
    .line 114
    move-result-object v0

    .line 115
    invoke-static {v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catch Ljava/lang/OutOfMemoryError; {:try_start_2 .. :try_end_2} :catch_1

    .line 116
    .line 117
    .line 118
    move-object v4, v5

    .line 119
    goto :goto_1

    .line 120
    :goto_2
    move-object v10, v4

    .line 121
    move v4, v0

    .line 122
    goto :goto_5

    .line 123
    :goto_3
    const-string v10, "MX.Loader.Heavy"

    .line 124
    .line 125
    new-instance v11, Ljava/lang/StringBuilder;

    .line 126
    .line 127
    const-string v12, "Can\'t decode "

    .line 128
    .line 129
    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 130
    .line 131
    .line 132
    iget-object v12, v2, LFX$f;->E:Lcom/mxtech/media/directory/MediaFile;

    .line 133
    .line 134
    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 135
    .line 136
    .line 137
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 138
    .line 139
    .line 140
    move-result-object v11

    .line 141
    invoke-static {v10, v11, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 142
    .line 143
    .line 144
    move-object v10, v4

    .line 145
    :goto_4
    const/4 v4, 0x0

    .line 146
    goto :goto_5

    .line 147
    :cond_3
    move-object v10, v5

    .line 148
    goto :goto_4

    .line 149
    :goto_5
    iget v0, v2, LFX$f;->C:I

    iget-object v11, v2, LFX$f;->D:Lcom/mxtech/media/directory/MediaFile;

    if-eqz v11, :cond_ds_skip_meta

    iget-object v11, v11, Lcom/mxtech/media/directory/MediaFile;->d:Ljava/lang/String;

    invoke-static {v11}, Lcom/ds/player/MkvMediaHelper;->preloadMetadataForPath(Ljava/lang/String;)V

    :cond_ds_skip_meta
    const/4 v11, 0x3

    .line 152
    if-eqz v0, :cond_14

    .line 153
    .line 154
    iget-object v0, v1, LFX$c;->r:LFX;

    .line 155
    .line 156
    iget-object v12, v1, LFX$c;->p:Lcom/mxtech/media/service/a;

    .line 157
    .line 158
    iget-object v0, v0, LFX;->a:Ljava/lang/ref/WeakReference;

    .line 159
    .line 160
    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 161
    .line 162
    .line 163
    move-result-object v0

    .line 164
    check-cast v0, LFX$b;

    .line 165
    .line 166
    if-eqz v0, :cond_4

    .line 167
    .line 168
    invoke-interface {v0, v12}, LFX$b;->Q0(Lcom/mxtech/media/service/a;)Lcom/mxtech/media/service/a;

    .line 169
    .line 170
    .line 171
    move-result-object v0

    .line 172
    goto :goto_6

    .line 173
    :cond_4
    move-object v0, v5

    .line 174
    :goto_6
    iput-object v0, v1, LFX$c;->p:Lcom/mxtech/media/service/a;

    .line 175
    .line 176
    if-eqz v0, :cond_14

    .line 177
    .line 178
    iget-boolean v0, v1, LFX$c;->q:Z

    .line 179
    .line 180
    if-nez v0, :cond_5

    .line 181
    .line 182
    invoke-static {}, Landroid/os/Looper;->myQueue()Landroid/os/MessageQueue;

    .line 183
    .line 184
    .line 185
    move-result-object v0

    .line 186
    invoke-virtual {v0, v1}, Landroid/os/MessageQueue;->addIdleHandler(Landroid/os/MessageQueue$IdleHandler;)V

    .line 187
    .line 188
    .line 189
    iput-boolean v8, v1, LFX$c;->q:Z

    .line 190
    .line 191
    :cond_5
    iget v0, v2, LFX$h;->k:I

    .line 192
    .line 193
    iget v12, v2, LFX$f;->C:I

    .line 194
    .line 195
    or-int/2addr v0, v12

    .line 196
    iput v0, v2, LFX$h;->k:I

    .line 197
    .line 198
    :try_start_3
    new-instance v12, Luy;

    .line 199
    .line 200
    iget-object v0, v1, LFX$c;->p:Lcom/mxtech/media/service/a;

    .line 201
    .line 202
    iget-object v13, v2, LFX$f;->D:Lcom/mxtech/media/directory/MediaFile;

    .line 203
    .line 204
    iget-object v13, v13, Lcom/mxtech/media/directory/MediaFile;->d:Ljava/lang/String;

    .line 205
    .line 206
    invoke-direct {v12, v0, v13, v8}, Luy;-><init>(Lcom/mxtech/media/service/a;Ljava/lang/String;Z)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_8

    .line 207
    .line 208
    .line 209
    :try_start_4
    iget v0, v2, LFX$f;->C:I

    .line 210
    .line 211
    and-int/2addr v0, v8

    .line 212
    if-eqz v0, :cond_d

    .line 213
    .line 214
    invoke-virtual {v12}, Luy;->duration()I

    .line 215
    .line 216
    .line 217
    move-result v0

    .line 218
    iput v0, v2, LFX$h;->n:I

    .line 219
    .line 220
    invoke-virtual {v12}, Luy;->p()I

    .line 221
    .line 222
    .line 223
    move-result v0

    .line 224
    iput v0, v2, LFX$h;->y:I

    .line 225
    .line 226
    invoke-virtual {v12}, Luy;->h()I

    .line 227
    .line 228
    .line 229
    move-result v0

    .line 230
    iput v0, v2, LFX$h;->z:I

    .line 231
    .line 232
    invoke-virtual {v12}, Luy;->frameTime()I

    .line 233
    .line 234
    .line 235
    move-result v0

    .line 236
    iput v0, v2, LFX$h;->x:I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 237
    .line 238
    :try_start_5
    invoke-virtual {v12, v8}, Luy;->W(I)Ljava/lang/String;

    .line 239
    .line 240
    .line 241
    invoke-virtual {v12, v7}, Luy;->W(I)Ljava/lang/String;

    .line 242
    .line 243
    .line 244
    move-result-object v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 245
    if-eqz v0, :cond_7

    .line 246
    .line 247
    :try_start_6
    invoke-virtual {v12, v7}, Luy;->W(I)Ljava/lang/String;

    .line 248
    .line 249
    .line 250
    move-result-object v0

    .line 251
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    .line 252
    .line 253
    .line 254
    move-result v0

    .line 255
    if-eqz v0, :cond_6

    .line 256
    .line 257
    goto :goto_7

    .line 258
    :cond_6
    invoke-virtual {v12, v7}, Luy;->W(I)Ljava/lang/String;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 259
    .line 260
    .line 261
    goto :goto_8

    .line 262
    :catchall_0
    move-exception v0

    .line 263
    goto/16 :goto_16

    .line 264
    .line 265
    :cond_7
    :goto_7
    :try_start_7
    iget-object v0, v2, LFX$f;->D:Lcom/mxtech/media/directory/MediaFile;

    .line 266
    .line 267
    invoke-virtual {v0}, Lcom/mxtech/media/directory/MediaFile;->j()Ljava/lang/String;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    .line 268
    .line 269
    .line 270
    :goto_8
    :try_start_8
    invoke-virtual {v12, v6}, Luy;->W(I)Ljava/lang/String;
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    .line 271
    .line 272
    .line 273
    :try_start_9
    invoke-virtual {v12}, Luy;->getStreamTypes()[I

    .line 274
    .line 275
    .line 276
    move-result-object v7

    .line 277
    array-length v13, v7

    .line 278
    const/4 v14, 0x0

    .line 279
    const/4 v15, 0x0

    .line 280
    :goto_9
    if-ge v14, v13, :cond_c

    .line 281
    .line 282
    aget v0, v7, v14

    .line 283
    .line 284
    if-eqz v0, :cond_a

    .line 285
    .line 286
    if-eq v0, v8, :cond_9

    .line 287
    .line 288
    if-eq v0, v11, :cond_8

    .line 289
    .line 290
    move-object/from16 v16, v10

    .line 291
    .line 292
    goto :goto_e

    .line 293
    :cond_8
    iget-byte v0, v2, LFX$h;->r:B

    .line 294
    .line 295
    add-int/2addr v0, v8

    .line 296
    int-to-byte v0, v0

    .line 297
    iput-byte v0, v2, LFX$h;->r:B
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    .line 298
    .line 299
    :try_start_a
    iget-object v0, v12, Luy;->d:Lcom/mxtech/media/service/a;
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_a} :catch_3
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    .line 300
    .line 301
    move-object/from16 v16, v10

    .line 302
    .line 303
    :try_start_b
    iget-wide v9, v12, Luy;->e:J

    .line 304
    .line 305
    invoke-interface {v0, v15, v9, v10}, Lcom/mxtech/media/service/a;->b0(IJ)I

    .line 306
    .line 307
    .line 308
    move-result v0
    :try_end_b
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_b} :catch_2
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    .line 309
    goto :goto_b

    .line 310
    :catch_2
    move-exception v0

    .line 311
    goto :goto_a

    .line 312
    :catchall_1
    move-exception v0

    .line 313
    move-object/from16 v16, v10

    .line 314
    .line 315
    goto :goto_c

    .line 316
    :catch_3
    move-exception v0

    .line 317
    move-object/from16 v16, v10

    .line 318
    .line 319
    :goto_a
    :try_start_c
    const-string v9, "MX"

    .line 320
    .line 321
    const-string v10, ""

    .line 322
    .line 323
    invoke-static {v9, v10, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 324
    .line 325
    .line 326
    const/4 v0, 0x0

    .line 327
    :goto_b
    invoke-static {v0}, Lcom/mxtech/media/FFPlayer;->d0(I)I

    .line 328
    .line 329
    .line 330
    move-result v0

    .line 331
    if-ltz v0, :cond_b

    .line 332
    .line 333
    iget v9, v2, LFX$h;->t:I

    .line 334
    .line 335
    shl-int v0, v8, v0

    .line 336
    .line 337
    or-int/2addr v0, v9

    .line 338
    iput v0, v2, LFX$h;->t:I

    .line 339
    .line 340
    goto :goto_e

    .line 341
    :catchall_2
    move-exception v0

    .line 342
    :goto_c
    move-object/from16 v10, v16

    .line 343
    .line 344
    goto/16 :goto_16

    .line 345
    .line 346
    :catchall_3
    move-exception v0

    .line 347
    move-object/from16 v16, v10

    .line 348
    .line 349
    goto/16 :goto_16

    .line 350
    .line 351
    :cond_9
    move-object/from16 v16, v10

    .line 352
    .line 353
    iget-byte v0, v2, LFX$h;->q:B

    .line 354
    .line 355
    add-int/2addr v0, v8

    .line 356
    int-to-byte v0, v0

    .line 357
    iput-byte v0, v2, LFX$h;->q:B
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_2

    .line 358
    .line 359
    goto :goto_e

    .line 360
    :cond_a
    move-object/from16 v16, v10

    .line 361
    .line 362
    :try_start_d
    iget-object v0, v12, Luy;->d:Lcom/mxtech/media/service/a;

    .line 363
    .line 364
    iget-wide v9, v12, Luy;->e:J

    .line 365
    .line 366
    invoke-interface {v0, v15, v9, v10}, Lcom/mxtech/media/service/a;->I0(IJ)I

    .line 367
    .line 368
    .line 369
    move-result v0
    :try_end_d
    .catch Landroid/os/RemoteException; {:try_start_d .. :try_end_d} :catch_4
    .catchall {:try_start_d .. :try_end_d} :catchall_2

    .line 370
    goto :goto_d

    .line 371
    :catch_4
    move-exception v0

    .line 372
    :try_start_e
    const-string v9, "MX"

    .line 373
    .line 374
    const-string v10, ""

    .line 375
    .line 376
    invoke-static {v9, v10, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 377
    .line 378
    .line 379
    const/4 v0, 0x0

    .line 380
    :goto_d
    and-int/lit16 v0, v0, 0x400

    .line 381
    .line 382
    if-nez v0, :cond_b

    .line 383
    .line 384
    iget-byte v0, v2, LFX$h;->p:B

    .line 385
    .line 386
    add-int/2addr v0, v8

    .line 387
    int-to-byte v0, v0

    .line 388
    iput-byte v0, v2, LFX$h;->p:B

    .line 389
    .line 390
    :cond_b
    :goto_e
    add-int/lit8 v15, v15, 0x1

    .line 391
    .line 392
    add-int/lit8 v14, v14, 0x1

    .line 393
    .line 394
    move-object/from16 v10, v16

    .line 395
    .line 396
    const/4 v9, 0x0

    .line 397
    goto :goto_9

    .line 398
    :cond_c
    move-object/from16 v16, v10

    .line 399
    .line 400
    iget v0, v2, LFX$f;->C:I

    .line 401
    .line 402
    and-int/lit8 v0, v0, -0x2

    .line 403
    .line 404
    iput v0, v2, LFX$f;->C:I

    .line 405
    .line 406
    goto :goto_f

    .line 407
    :cond_d
    move-object/from16 v16, v10

    .line 408
    .line 409
    :goto_f
    iget v0, v2, LFX$f;->C:I

    .line 410
    .line 411
    and-int/2addr v0, v6

    .line 412
    if-eqz v0, :cond_12

    .line 413
    .line 414
    monitor-enter p0
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_2

    .line 415
    :try_start_f
    iget-boolean v0, v1, LFX$c;->e:Z

    .line 416
    .line 417
    if-eqz v0, :cond_e

    .line 418
    .line 419
    monitor-exit p0
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_4

    .line 420
    :try_start_10
    invoke-virtual {v12}, Luy;->close()V
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_5

    .line 421
    .line 422
    .line 423
    return-void

    .line 424
    :catch_5
    move-exception v0

    .line 425
    move-object/from16 v10, v16

    .line 426
    .line 427
    goto/16 :goto_17

    .line 428
    .line 429
    :catchall_4
    move-exception v0

    .line 430
    goto/16 :goto_14

    .line 431
    .line 432
    :cond_e
    :try_start_11
    iput-object v12, v1, LFX$c;->k:Luy;

    .line 433
    .line 434
    monitor-exit p0
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_4

    .line 435
    :try_start_12
    const-string v0, "MX.Loader.Heavy"

    .line 436
    .line 437
    new-instance v7, Ljava/lang/StringBuilder;

    .line 438
    .line 439
    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 440
    .line 441
    .line 442
    const-string v9, "Extracting ffmpeg thumb from "

    .line 443
    .line 444
    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 445
    .line 446
    .line 447
    iget-object v9, v2, LFX$f;->D:Lcom/mxtech/media/directory/MediaFile;

    .line 448
    .line 449
    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 450
    .line 451
    .line 452
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 453
    .line 454
    .line 455
    move-result-object v7

    .line 456
    invoke-static {v0, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 457
    .line 458
    .line 459
    sget v0, Lcom/mxtech/videoplayer/L;->f:I

    .line 460
    .line 461
    sget v7, Lcom/mxtech/videoplayer/L;->g:I

    .line 462
    .line 463
    iget-object v9, v2, LFX$f;->D:Lcom/mxtech/media/directory/MediaFile;

    if-eqz v9, :cond_ds_ff_thumb

    iget-object v9, v9, Lcom/mxtech/media/directory/MediaFile;->d:Ljava/lang/String;

    invoke-static {v9, v0, v7}, Lcom/ds/player/MkvMediaHelper;->extractEmbeddedCoverBitmap(Ljava/lang/String;II)Landroid/graphics/Bitmap;

    move-result-object v10

    if-nez v10, :cond_ds_got_ff_cover

    :cond_ds_ff_thumb
    invoke-virtual {v12, v0, v7}, Luy;->V(II)Landroid/graphics/Bitmap;

    .line 464
    .line 465
    .line 466
    move-result-object v10

    :cond_ds_got_ff_cover
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_7

    .line 467
    :try_start_13
    iget-object v0, v12, Luy;->d:Lcom/mxtech/media/service/a;

    .line 468
    .line 469
    iget-wide v13, v12, Luy;->e:J

    .line 470
    .line 471
    invoke-interface {v0, v13, v14}, Lcom/mxtech/media/service/a;->K(J)I

    .line 472
    .line 473
    .line 474
    move-result v0

    .line 475
    if-ne v0, v8, :cond_f

    .line 476
    .line 477
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 478
    .line 479
    goto :goto_12

    .line 480
    :catch_6
    move-exception v0

    .line 481
    goto :goto_11

    .line 482
    :cond_f
    if-nez v0, :cond_10

    .line 483
    .line 484
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_13 .. :try_end_13} :catch_6
    .catchall {:try_start_13 .. :try_end_13} :catchall_6

    .line 485
    .line 486
    goto :goto_12

    .line 487
    :cond_10
    :goto_10
    move-object v0, v5

    .line 488
    goto :goto_12

    .line 489
    :goto_11
    :try_start_14
    const-string v7, "MX"

    .line 490
    .line 491
    const-string v9, ""

    .line 492
    .line 493
    invoke-static {v7, v9, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 494
    .line 495
    .line 496
    goto :goto_10

    .line 497
    :goto_12
    iput-object v0, v2, LFX$h;->A:Ljava/lang/Boolean;
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_6

    .line 498
    .line 499
    :try_start_15
    monitor-enter p0
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_0

    .line 500
    :try_start_16
    iput-object v5, v1, LFX$c;->k:Luy;

    .line 501
    .line 502
    monitor-exit p0
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_5

    .line 503
    if-eqz v10, :cond_11

    .line 504
    .line 505
    :try_start_17
    iget v0, v2, LFX$f;->C:I

    .line 506
    .line 507
    and-int/lit8 v0, v0, -0x7

    .line 508
    .line 509
    iput v0, v2, LFX$f;->C:I

    .line 510
    .line 511
    goto :goto_15

    .line 512
    :cond_11
    iget-boolean v0, v1, LFX$c;->e:Z

    .line 513
    .line 514
    if-eqz v0, :cond_13

    .line 515
    .line 516
    iget v0, v2, LFX$h;->k:I

    .line 517
    .line 518
    and-int/lit8 v0, v0, -0x3

    .line 519
    .line 520
    iput v0, v2, LFX$h;->k:I

    .line 521
    .line 522
    iget v0, v2, LFX$f;->C:I

    .line 523
    .line 524
    and-int/lit8 v0, v0, -0x3

    .line 525
    .line 526
    iput v0, v2, LFX$f;->C:I
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_0

    .line 527
    .line 528
    goto :goto_15

    .line 529
    :catchall_5
    move-exception v0

    .line 530
    :try_start_18
    monitor-exit p0
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_5

    .line 531
    :try_start_19
    throw v0

    .line 532
    :catchall_6
    move-exception v0

    .line 533
    goto :goto_13

    .line 534
    :catchall_7
    move-exception v0

    .line 535
    move-object/from16 v10, v16

    .line 536
    .line 537
    :goto_13
    monitor-enter p0
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_0

    .line 538
    :try_start_1a
    iput-object v5, v1, LFX$c;->k:Luy;

    .line 539
    .line 540
    monitor-exit p0
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_8

    .line 541
    :try_start_1b
    throw v0
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_0

    .line 542
    :catchall_8
    move-exception v0

    .line 543
    :try_start_1c
    monitor-exit p0
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_8

    .line 544
    :try_start_1d
    throw v0
    :try_end_1d
    .catchall {:try_start_1d .. :try_end_1d} :catchall_0

    .line 545
    :goto_14
    :try_start_1e
    monitor-exit p0
    :try_end_1e
    .catchall {:try_start_1e .. :try_end_1e} :catchall_4

    .line 546
    :try_start_1f
    throw v0
    :try_end_1f
    .catchall {:try_start_1f .. :try_end_1f} :catchall_2

    .line 547
    :cond_12
    move-object/from16 v10, v16

    .line 548
    .line 549
    :cond_13
    :goto_15
    :try_start_20
    invoke-virtual {v12}, Luy;->close()V

    .line 550
    .line 551
    .line 552
    goto :goto_18

    .line 553
    :catch_7
    move-exception v0

    .line 554
    goto :goto_17

    .line 555
    :goto_16
    invoke-virtual {v12}, Luy;->close()V

    .line 556
    .line 557
    .line 558
    throw v0
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_20 .. :try_end_20} :catch_7

    .line 559
    :catch_8
    move-exception v0

    .line 560
    move-object/from16 v16, v10

    .line 561
    .line 562
    :goto_17
    const-string v5, "MX.Loader.Heavy"

    .line 563
    .line 564
    const-string v7, "Can\'t load from ffmpeg."

    .line 565
    .line 566
    invoke-static {v5, v7, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 567
    .line 568
    .line 569
    goto :goto_18

    .line 570
    :cond_14
    move-object/from16 v16, v10

    .line 571
    .line 572
    move-object/from16 v10, v16

    .line 573
    .line 574
    :goto_18
    iget v0, v2, LFX$f;->C:I

    .line 575
    .line 576
    if-eqz v0, :cond_1a

    .line 577
    .line 578
    iget-boolean v5, v1, LFX$c;->e:Z

    .line 579
    .line 580
    if-eqz v5, :cond_15

    .line 581
    .line 582
    return-void

    .line 583
    :cond_15
    iget v5, v2, LFX$h;->k:I

    .line 584
    .line 585
    or-int/2addr v0, v5

    .line 586
    iput v0, v2, LFX$h;->k:I

    .line 587
    .line 588
    new-instance v5, LlZ;

    .line 589
    .line 590
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 591
    .line 592
    .line 593
    :try_start_21
    iget-object v0, v2, LFX$f;->D:Lcom/mxtech/media/directory/MediaFile;

    .line 594
    .line 595
    iget-object v0, v0, Lcom/mxtech/media/directory/MediaFile;->d:Ljava/lang/String;

    .line 596
    .line 597
    invoke-virtual {v5, v0}, Landroid/media/MediaMetadataRetriever;->setDataSource(Ljava/lang/String;)V

    .line 598
    .line 599
    .line 600
    iget v0, v2, LFX$f;->C:I

    .line 601
    .line 602
    and-int/2addr v0, v8

    .line 603
    if-eqz v0, :cond_18

    .line 604
    .line 605
    const/16 v0, 0x9

    .line 606
    .line 607
    invoke-virtual {v5, v0}, LlZ;->extractMetadata(I)Ljava/lang/String;

    .line 608
    .line 609
    .line 610
    move-result-object v0
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_21 .. :try_end_21} :catch_e
    .catchall {:try_start_21 .. :try_end_21} :catchall_9

    .line 611
    if-eqz v0, :cond_16

    .line 612
    .line 613
    :try_start_22
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 614
    .line 615
    .line 616
    move-result v0

    .line 617
    iput v0, v2, LFX$h;->n:I
    :try_end_22
    .catch Ljava/lang/NumberFormatException; {:try_start_22 .. :try_end_22} :catch_9
    .catch Ljava/lang/Exception; {:try_start_22 .. :try_end_22} :catch_e
    .catchall {:try_start_22 .. :try_end_22} :catchall_9

    .line 618
    .line 619
    goto :goto_19

    .line 620
    :catchall_9
    move-exception v0

    .line 621
    goto/16 :goto_1b

    .line 622
    .line 623
    :catch_9
    :cond_16
    :goto_19
    const/16 v0, 0x12

    .line 624
    .line 625
    :try_start_23
    invoke-virtual {v5, v0}, LlZ;->extractMetadata(I)Ljava/lang/String;

    .line 626
    .line 627
    .line 628
    move-result-object v0
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_23 .. :try_end_23} :catch_e
    .catchall {:try_start_23 .. :try_end_23} :catchall_9

    .line 629
    if-eqz v0, :cond_17

    .line 630
    .line 631
    :try_start_24
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 632
    .line 633
    .line 634
    move-result v0

    .line 635
    iput v0, v2, LFX$h;->y:I
    :try_end_24
    .catch Ljava/lang/NumberFormatException; {:try_start_24 .. :try_end_24} :catch_a
    .catch Ljava/lang/Exception; {:try_start_24 .. :try_end_24} :catch_e
    .catchall {:try_start_24 .. :try_end_24} :catchall_9

    .line 636
    .line 637
    :catch_a
    :cond_17
    const/16 v0, 0x13

    .line 638
    .line 639
    :try_start_25
    invoke-virtual {v5, v0}, LlZ;->extractMetadata(I)Ljava/lang/String;

    .line 640
    .line 641
    .line 642
    move-result-object v0
    :try_end_25
    .catch Ljava/lang/Exception; {:try_start_25 .. :try_end_25} :catch_e
    .catchall {:try_start_25 .. :try_end_25} :catchall_9

    .line 643
    if-eqz v0, :cond_18

    .line 644
    .line 645
    :try_start_26
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 646
    .line 647
    .line 648
    move-result v0

    .line 649
    iput v0, v2, LFX$h;->z:I
    :try_end_26
    .catch Ljava/lang/NumberFormatException; {:try_start_26 .. :try_end_26} :catch_b
    .catch Ljava/lang/Exception; {:try_start_26 .. :try_end_26} :catch_e
    .catchall {:try_start_26 .. :try_end_26} :catchall_9

    .line 650
    .line 651
    :catch_b
    :cond_18
    :try_start_27
    iget v0, v2, LFX$f;->C:I

    .line 652
    .line 653
    and-int/2addr v0, v6

    .line 654
    if-eqz v0, :cond_19

    .line 655
    .line 656
    const-string v0, "MX.Loader.Heavy"

    .line 657
    .line 658
    new-instance v7, Ljava/lang/StringBuilder;

    .line 659
    .line 660
    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 661
    .line 662
    .line 663
    const-string v9, "Extracting built-in thumb from "

    .line 664
    .line 665
    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 666
    .line 667
    .line 668
    iget-object v9, v2, LFX$f;->D:Lcom/mxtech/media/directory/MediaFile;

    .line 669
    .line 670
    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 671
    .line 672
    .line 673
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 674
    .line 675
    .line 676
    move-result-object v7

    .line 677
    invoke-static {v0, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_27
    .catch Ljava/lang/Exception; {:try_start_27 .. :try_end_27} :catch_e
    .catchall {:try_start_27 .. :try_end_27} :catchall_9

    .line 678
    .line 679
    .line 680
    :try_start_28
    sget v0, Lcom/mxtech/videoplayer/L;->f:I

    .line 681
    .line 682
    sget v7, Lcom/mxtech/videoplayer/L;->g:I

    .line 683
    .line 684
    iget-object v9, v2, LFX$f;->D:Lcom/mxtech/media/directory/MediaFile;

    if-eqz v9, :cond_ds_mmr_thumb

    iget-object v9, v9, Lcom/mxtech/media/directory/MediaFile;->d:Ljava/lang/String;

    invoke-static {v9, v0, v7}, Lcom/ds/player/MkvMediaHelper;->extractEmbeddedCoverBitmap(Ljava/lang/String;II)Landroid/graphics/Bitmap;

    move-result-object v10

    if-nez v10, :cond_ds_got_mmr_cover

    :cond_ds_mmr_thumb
    invoke-virtual {v5, v0, v7}, LlZ;->a(II)Landroid/graphics/Bitmap;

    .line 685
    .line 686
    .line 687
    move-result-object v10

    :cond_ds_got_mmr_cover
    if-eqz v10, :cond_19

    .line 689
    .line 690
    iget v0, v2, LFX$f;->C:I

    .line 691
    .line 692
    and-int/lit8 v0, v0, -0x7

    .line 693
    .line 694
    iput v0, v2, LFX$f;->C:I
    :try_end_28
    .catch Ljava/lang/OutOfMemoryError; {:try_start_28 .. :try_end_28} :catch_c
    .catch Ljava/lang/Exception; {:try_start_28 .. :try_end_28} :catch_e
    .catchall {:try_start_28 .. :try_end_28} :catchall_9

    .line 695
    .line 696
    goto :goto_1a

    .line 697
    :catch_c
    move-exception v0

    .line 698
    :try_start_29
    const-string v7, "MX.Loader.Heavy"

    .line 699
    .line 700
    new-instance v9, Ljava/lang/StringBuilder;

    .line 701
    .line 702
    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    .line 703
    .line 704
    .line 705
    const-string v12, "Can\'t extract thumbnail from "

    .line 706
    .line 707
    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 708
    .line 709
    .line 710
    iget-object v12, v2, LFX$f;->D:Lcom/mxtech/media/directory/MediaFile;

    .line 711
    .line 712
    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 713
    .line 714
    .line 715
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 716
    .line 717
    .line 718
    move-result-object v9

    .line 719
    invoke-static {v7, v9, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_29
    .catch Ljava/lang/Exception; {:try_start_29 .. :try_end_29} :catch_e
    .catchall {:try_start_29 .. :try_end_29} :catchall_9

    .line 720
    .line 721
    .line 722
    :cond_19
    :goto_1a
    :try_start_2a
    invoke-virtual {v5}, Landroid/media/MediaMetadataRetriever;->release()V
    :try_end_2a
    .catch Ljava/lang/Exception; {:try_start_2a .. :try_end_2a} :catch_d

    .line 723
    .line 724
    .line 725
    goto :goto_1c

    .line 726
    :catch_d
    nop

    .line 727
    goto :goto_1c

    .line 728
    :catch_e
    :try_start_2b
    const-string v0, "MX.Loader.Heavy"

    .line 729
    .line 730
    const-string v7, "Can\'t load from built-in."

    .line 731
    .line 732
    invoke-static {v0, v7}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2b
    .catchall {:try_start_2b .. :try_end_2b} :catchall_9

    .line 733
    .line 734
    .line 735
    goto :goto_1a

    .line 736
    :goto_1b
    :try_start_2c
    invoke-virtual {v5}, Landroid/media/MediaMetadataRetriever;->release()V
    :try_end_2c
    .catch Ljava/lang/Exception; {:try_start_2c .. :try_end_2c} :catch_f

    .line 737
    .line 738
    .line 739
    :catch_f
    throw v0

    .line 740
    :cond_1a
    :goto_1c
    iget-object v0, v1, LFX$c;->r:LFX;

    .line 741
    .line 742
    invoke-static {v0, v2, v10}, LFX;->a(LFX;LFX$f;Landroid/graphics/Bitmap;)V

    .line 743
    .line 744
    .line 745
    if-eqz v3, :cond_23

    .line 746
    .line 747
    iget v0, v2, LFX$h;->k:I

    .line 748
    .line 749
    and-int/2addr v0, v11

    .line 750
    if-eqz v0, :cond_23

    .line 751
    .line 752
    new-instance v0, Landroid/content/ContentValues;

    .line 753
    .line 754
    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 755
    .line 756
    .line 757
    iget v3, v2, LFX$h;->k:I

    .line 758
    .line 759
    and-int/2addr v3, v8

    .line 760
    if-eqz v3, :cond_1b

    .line 761
    .line 762
    const-string v3, "Read"

    .line 763
    .line 764
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 765
    .line 766
    .line 767
    move-result-object v5

    .line 768
    invoke-virtual {v0, v3, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 769
    .line 770
    .line 771
    const-string v3, "VideoTrackCount"

    .line 772
    .line 773
    iget-byte v5, v2, LFX$h;->p:B

    .line 774
    .line 775
    invoke-static {v5}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 776
    .line 777
    .line 778
    move-result-object v5

    .line 779
    invoke-virtual {v0, v3, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Byte;)V

    .line 780
    .line 781
    .line 782
    const-string v3, "AudioTrackCount"

    .line 783
    .line 784
    iget-byte v5, v2, LFX$h;->q:B

    .line 785
    .line 786
    invoke-static {v5}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 787
    .line 788
    .line 789
    move-result-object v5

    .line 790
    invoke-virtual {v0, v3, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Byte;)V

    .line 791
    .line 792
    .line 793
    const-string v3, "SubtitleTrackCount"

    .line 794
    .line 795
    iget-byte v5, v2, LFX$h;->r:B

    .line 796
    .line 797
    invoke-static {v5}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 798
    .line 799
    .line 800
    move-result-object v5

    .line 801
    invoke-virtual {v0, v3, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Byte;)V

    .line 802
    .line 803
    .line 804
    const-string v3, "SubtitleTrackTypes"

    .line 805
    .line 806
    iget v5, v2, LFX$h;->t:I

    .line 807
    .line 808
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 809
    .line 810
    .line 811
    move-result-object v5

    .line 812
    invoke-virtual {v0, v3, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 813
    .line 814
    .line 815
    const-string v3, "Duration"

    .line 816
    .line 817
    iget v5, v2, LFX$h;->n:I

    .line 818
    .line 819
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 820
    .line 821
    .line 822
    move-result-object v5

    .line 823
    invoke-virtual {v0, v3, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 824
    .line 825
    .line 826
    const-string v3, "FrameTime"

    .line 827
    .line 828
    iget v5, v2, LFX$h;->x:I

    .line 829
    .line 830
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 831
    .line 832
    .line 833
    move-result-object v5

    .line 834
    invoke-virtual {v0, v3, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 835
    .line 836
    .line 837
    const-string v3, "Width"

    .line 838
    .line 839
    iget v5, v2, LFX$h;->y:I

    .line 840
    .line 841
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 842
    .line 843
    .line 844
    move-result-object v5

    .line 845
    invoke-virtual {v0, v3, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 846
    .line 847
    .line 848
    const-string v3, "Height"

    .line 849
    .line 850
    iget v5, v2, LFX$h;->z:I

    .line 851
    .line 852
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 853
    .line 854
    .line 855
    move-result-object v5

    .line 856
    invoke-virtual {v0, v3, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 857
    .line 858
    .line 859
    :cond_1b
    iget-object v3, v2, LFX$h;->A:Ljava/lang/Boolean;

    .line 860
    .line 861
    if-eqz v3, :cond_1c

    .line 862
    .line 863
    const-string v5, "Interlaced"

    .line 864
    .line 865
    invoke-virtual {v0, v5, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 866
    .line 867
    .line 868
    :cond_1c
    iget v3, v2, LFX$h;->k:I

    .line 869
    .line 870
    and-int/2addr v3, v6

    .line 871
    if-eqz v3, :cond_1e

    .line 872
    .line 873
    const-string v3, "NoThumbnail"

    .line 874
    .line 875
    if-nez v10, :cond_1d

    .line 876
    .line 877
    const/4 v9, 0x1

    .line 878
    goto :goto_1d

    .line 879
    :cond_1d
    const/4 v9, 0x0

    .line 880
    :goto_1d
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 881
    .line 882
    .line 883
    move-result-object v5

    .line 884
    invoke-virtual {v0, v3, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 885
    .line 886
    .line 887
    const-string v3, "LastModified"

    .line 888
    .line 889
    iget-object v5, v2, LFX$f;->D:Lcom/mxtech/media/directory/MediaFile;

    .line 890
    .line 891
    invoke-virtual {v5}, Lcom/mxtech/media/directory/MediaFile;->e()J

    .line 892
    .line 893
    .line 894
    move-result-wide v5

    .line 895
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 896
    .line 897
    .line 898
    move-result-object v5

    .line 899
    invoke-virtual {v0, v3, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 900
    .line 901
    .line 902
    const-string v3, "Size"

    .line 903
    .line 904
    iget-object v5, v2, LFX$f;->D:Lcom/mxtech/media/directory/MediaFile;

    .line 905
    .line 906
    invoke-virtual {v5}, Lcom/mxtech/media/directory/MediaFile;->f()J

    .line 907
    .line 908
    .line 909
    move-result-wide v5

    .line 910
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 911
    .line 912
    .line 913
    move-result-object v5

    .line 914
    invoke-virtual {v0, v3, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 915
    .line 916
    .line 917
    :cond_1e
    :try_start_2d
    invoke-static {}, LSW;->p()LSW;

    .line 918
    .line 919
    .line 920
    move-result-object v3

    .line 921
    iget-object v5, v2, LFX$f;->D:Lcom/mxtech/media/directory/MediaFile;

    .line 922
    .line 923
    invoke-virtual {v3, v5, v0}, LSW;->J(Lcom/mxtech/media/directory/MediaFile;Landroid/content/ContentValues;)I

    .line 924
    .line 925
    .line 926
    move-result v0
    :try_end_2d
    .catch Ljava/lang/Exception; {:try_start_2d .. :try_end_2d} :catch_10

    .line 927
    if-eqz v10, :cond_23

    .line 928
    .line 929
    if-nez v4, :cond_23

    .line 930
    .line 931
    :try_start_2e
    sget-boolean v3, LFX;->g:Z

    .line 932
    .line 933
    if-nez v3, :cond_1f

    .line 934
    .line 935
    iget-boolean v3, v1, LFX$c;->q:Z

    .line 936
    .line 937
    if-nez v3, :cond_1f

    .line 938
    .line 939
    invoke-static {}, Landroid/os/Looper;->myQueue()Landroid/os/MessageQueue;

    .line 940
    .line 941
    .line 942
    move-result-object v3

    .line 943
    invoke-virtual {v3, v1}, Landroid/os/MessageQueue;->addIdleHandler(Landroid/os/MessageQueue$IdleHandler;)V

    .line 944
    .line 945
    .line 946
    iput-boolean v8, v1, LFX$c;->q:Z

    .line 947
    .line 948
    goto :goto_1e

    .line 949
    :catchall_a
    move-exception v0

    .line 950
    goto :goto_1f

    .line 951
    :cond_1f
    :goto_1e
    sget-boolean v3, LV90;->U0:Z

    .line 952
    .line 953
    if-eqz v3, :cond_23

    .line 954
    .line 955
    sget v3, Lm30;->a:I

    .line 956
    .line 957
    const/16 v4, 0xa

    .line 958
    .line 959
    if-ne v3, v4, :cond_22

    .line 960
    .line 961
    iget-object v2, v2, LFX$f;->D:Lcom/mxtech/media/directory/MediaFile;

    .line 962
    .line 963
    iget-boolean v3, v1, LFX$c;->q:Z

    .line 964
    .line 965
    if-nez v3, :cond_20

    .line 966
    .line 967
    invoke-static {}, Landroid/os/Looper;->myQueue()Landroid/os/MessageQueue;

    .line 968
    .line 969
    .line 970
    move-result-object v3

    .line 971
    invoke-virtual {v3, v1}, Landroid/os/MessageQueue;->addIdleHandler(Landroid/os/MessageQueue$IdleHandler;)V

    .line 972
    .line 973
    .line 974
    iput-boolean v8, v1, LFX$c;->q:Z

    .line 975
    .line 976
    :cond_20
    iget-object v3, v1, LFX$c;->n:Ljava/util/LinkedList;

    .line 977
    .line 978
    if-nez v3, :cond_21

    .line 979
    .line 980
    new-instance v3, Ljava/util/LinkedList;

    .line 981
    .line 982
    invoke-direct {v3}, Ljava/util/LinkedList;-><init>()V

    .line 983
    .line 984
    .line 985
    iput-object v3, v1, LFX$c;->n:Ljava/util/LinkedList;

    .line 986
    .line 987
    :cond_21
    iget-object v3, v1, LFX$c;->n:Ljava/util/LinkedList;

    .line 988
    .line 989
    new-instance v4, LFX$i;

    .line 990
    .line 991
    invoke-direct {v4, v0, v2, v10}, LFX$i;-><init>(ILcom/mxtech/media/directory/MediaFile;Landroid/graphics/Bitmap;)V

    .line 992
    .line 993
    .line 994
    invoke-virtual {v3, v4}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 995
    .line 996
    .line 997
    goto :goto_20

    .line 998
    :cond_22
    sget-object v3, Lcom/mxtech/videoplayer/L;->q:LEw0;

    .line 999
    .line 1000
    iget-object v2, v2, LFX$f;->D:Lcom/mxtech/media/directory/MediaFile;

    .line 1001
    .line 1002
    invoke-virtual {v3, v0, v2, v10}, LEw0;->e(ILcom/mxtech/media/directory/MediaFile;Landroid/graphics/Bitmap;)V
    :try_end_2e
    .catchall {:try_start_2e .. :try_end_2e} :catchall_a

    .line 1003
    .line 1004
    .line 1005
    goto :goto_20

    .line 1006
    :goto_1f
    :try_start_2f
    throw v0
    :try_end_2f
    .catch Ljava/lang/Exception; {:try_start_2f .. :try_end_2f} :catch_10

    .line 1007
    :catch_10
    move-exception v0

    .line 1008
    const-string v2, "MX.Loader.Heavy"

    .line 1009
    .line 1010
    const-string v3, ""

    .line 1011
    .line 1012
    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1013
    .line 1014
    .line 1015
    :cond_23
    :goto_20
    return-void
.end method

.method public final queueIdle()Z
    .locals 5

    .line 1
    iget-object v0, p0, LFX$c;->p:Lcom/mxtech/media/service/a;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    iget-object v1, p0, LFX$c;->r:LFX;

    .line 6
    .line 7
    invoke-virtual {v1, v0}, LFX;->f(Lcom/mxtech/media/service/a;)V

    .line 8
    .line 9
    .line 10
    const/4 v0, 0x0

    .line 11
    iput-object v0, p0, LFX$c;->p:Lcom/mxtech/media/service/a;

    .line 12
    .line 13
    :cond_0
    sget-boolean v0, LFX;->g:Z

    .line 14
    .line 15
    const/4 v1, 0x1

    .line 16
    if-nez v0, :cond_1

    .line 17
    .line 18
    sget-object v0, Lcom/mxtech/videoplayer/L;->s:LUW;

    .line 19
    .line 20
    invoke-virtual {v0, p0}, LUW;->c(LUW$c;)V

    .line 21
    .line 22
    .line 23
    sput-boolean v1, LFX;->g:Z

    .line 24
    .line 25
    :cond_1
    iget-object v0, p0, LFX$c;->n:Ljava/util/LinkedList;

    .line 26
    .line 27
    if-eqz v0, :cond_4

    .line 28
    .line 29
    :cond_2
    iget-object v0, p0, LFX$c;->n:Ljava/util/LinkedList;

    .line 30
    .line 31
    invoke-virtual {v0}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    move-result-object v0

    .line 35
    check-cast v0, LFX$i;

    .line 36
    .line 37
    if-eqz v0, :cond_3

    .line 38
    .line 39
    sget-object v2, Lcom/mxtech/videoplayer/L;->q:LEw0;

    .line 40
    .line 41
    iget-object v3, v0, LFX$i;->b:Lcom/mxtech/media/directory/MediaFile;

    .line 42
    .line 43
    iget-object v4, v0, LFX$i;->c:Landroid/graphics/Bitmap;

    .line 44
    .line 45
    iget v0, v0, LFX$i;->a:I

    .line 46
    .line 47
    invoke-virtual {v2, v0, v3, v4}, LEw0;->e(ILcom/mxtech/media/directory/MediaFile;Landroid/graphics/Bitmap;)V

    .line 48
    .line 49
    .line 50
    iget-object v0, p0, LFX$c;->d:Landroid/os/Handler;

    .line 51
    .line 52
    const/4 v2, 0x3

    .line 53
    invoke-virtual {v0, v2}, Landroid/os/Handler;->hasMessages(I)Z

    .line 54
    .line 55
    .line 56
    move-result v2

    .line 57
    if-nez v2, :cond_3

    .line 58
    .line 59
    const/4 v2, 0x2

    .line 60
    invoke-virtual {v0, v2}, Landroid/os/Handler;->hasMessages(I)Z

    .line 61
    .line 62
    .line 63
    move-result v0

    .line 64
    if-eqz v0, :cond_2

    .line 65
    .line 66
    :cond_3
    return v1

    .line 67
    :cond_4
    const/4 v0, 0x0

    .line 68
    iput-boolean v0, p0, LFX$c;->q:Z

    .line 69
    .line 70
    return v0
.end method

.method public final quit()Z
    .locals 4

    .line 1
    monitor-enter p0

    .line 2
    const/4 v0, 0x1

    .line 3
    :try_start_0
    iput-boolean v0, p0, LFX$c;->e:Z

    .line 4
    .line 5
    iget-object v0, p0, LFX$c;->k:Luy;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 6
    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    :try_start_1
    iget-object v1, v0, Luy;->d:Lcom/mxtech/media/service/a;

    .line 10
    .line 11
    iget-wide v2, v0, Luy;->e:J

    .line 12
    .line 13
    invoke-interface {v1, v2, v3}, Lcom/mxtech/media/service/a;->v1(J)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 14
    .line 15
    .line 16
    goto :goto_0

    .line 17
    :catch_0
    move-exception v0

    .line 18
    :try_start_2
    const-string v1, "MX"

    .line 19
    .line 20
    const-string v2, ""

    .line 21
    .line 22
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 23
    .line 24
    .line 25
    :cond_0
    :goto_0
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 26
    invoke-super {p0}, Landroid/os/HandlerThread;->quit()Z

    .line 27
    .line 28
    .line 29
    move-result v0

    .line 30
    return v0

    .line 31
    :catchall_0
    move-exception v0

    .line 32
    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 33
    throw v0
.end method

.method public final run()V
    .locals 5

    .line 1
    invoke-super {p0}, Landroid/os/HandlerThread;->run()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, LFX$c;->n:Ljava/util/LinkedList;

    .line 5
    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    invoke-virtual {v0}, Ljava/util/AbstractCollection;->iterator()Ljava/util/Iterator;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 13
    .line 14
    .line 15
    move-result v1

    .line 16
    if-eqz v1, :cond_0

    .line 17
    .line 18
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object v1

    .line 22
    check-cast v1, LFX$i;

    .line 23
    .line 24
    sget-object v2, Lcom/mxtech/videoplayer/L;->q:LEw0;

    .line 25
    .line 26
    iget v3, v1, LFX$i;->a:I

    .line 27
    .line 28
    iget-object v4, v1, LFX$i;->b:Lcom/mxtech/media/directory/MediaFile;

    .line 29
    .line 30
    iget-object v1, v1, LFX$i;->c:Landroid/graphics/Bitmap;

    .line 31
    .line 32
    invoke-virtual {v2, v3, v4, v1}, LEw0;->e(ILcom/mxtech/media/directory/MediaFile;Landroid/graphics/Bitmap;)V

    .line 33
    .line 34
    .line 35
    goto :goto_0

    .line 36
    :cond_0
    iget-object v0, p0, LFX$c;->p:Lcom/mxtech/media/service/a;

    .line 37
    .line 38
    if-eqz v0, :cond_1

    .line 39
    .line 40
    iget-object v1, p0, LFX$c;->r:LFX;

    .line 41
    .line 42
    invoke-virtual {v1, v0}, LFX;->f(Lcom/mxtech/media/service/a;)V

    .line 43
    .line 44
    .line 45
    const/4 v0, 0x0

    .line 46
    iput-object v0, p0, LFX$c;->p:Lcom/mxtech/media/service/a;

    .line 47
    .line 48
    :cond_1
    return-void
.end method
