.class public Lk90;
.super Ljava/lang/Object;
.source "OptionsMenuBaseDialog.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;
.implements Landroid/content/DialogInterface$OnDismissListener;
.implements Landroid/content/DialogInterface$OnShowListener;


# instance fields
.field public d:Landroidx/appcompat/app/d$a;

.field public e:I

.field public k:Lp90;

.field public n:Landroidx/appcompat/app/d;

.field public final p:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lk90;->p:Landroid/content/Context;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final a(I)V
    .locals 4

    .line 1
    iget-object v0, p0, Lk90;->n:Landroidx/appcompat/app/d;

    .line 2
    .line 3
    if-eqz v0, :cond_1

    .line 4
    .line 5
    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-eqz v0, :cond_1

    .line 10
    .line 11
    const/4 v0, 0x1

    .line 12
    if-ne p1, v0, :cond_0

    .line 13
    .line 14
    const p1, 0x3f6b851f    # 0.92f

    .line 15
    .line 16
    .line 17
    goto :goto_0

    .line 18
    :cond_0
    const p1, 0x3f2147ae    # 0.63f

    .line 19
    .line 20
    .line 21
    :goto_0
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    .line 22
    .line 23
    invoke-direct {v0}, Landroid/view/WindowManager$LayoutParams;-><init>()V

    .line 24
    .line 25
    .line 26
    iget-object v1, p0, Lk90;->n:Landroidx/appcompat/app/d;

    .line 27
    .line 28
    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    .line 29
    .line 30
    .line 31
    move-result-object v1

    .line 32
    invoke-virtual {v1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    .line 33
    .line 34
    .line 35
    move-result-object v1

    .line 36
    invoke-virtual {v0, v1}, Landroid/view/WindowManager$LayoutParams;->copyFrom(Landroid/view/WindowManager$LayoutParams;)I

    .line 37
    .line 38
    .line 39
    iget-object v1, p0, Lk90;->p:Landroid/content/Context;

    .line 40
    .line 41
    invoke-static {v1}, LPl0;->c(Landroid/content/Context;)I

    .line 42
    .line 43
    .line 44
    move-result v2

    .line 45
    int-to-float v2, v2

    .line 46
    const/high16 v3, 0x3f400000    # 0.75f

    .line 47
    .line 48
    mul-float v2, v2, v3

    .line 49
    .line 50
    float-to-int v2, v2

    .line 51
    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 52
    .line 53
    invoke-static {v1}, LPl0;->d(Landroid/content/Context;)I

    .line 54
    .line 55
    .line 56
    move-result v1

    .line 57
    int-to-float v1, v1

    .line 58
    mul-float v1, v1, p1

    .line 59
    .line 60
    float-to-int p1, v1

    .line 61
    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 62
    .line 63
    iget-object p1, p0, Lk90;->n:Landroidx/appcompat/app/d;

    .line 64
    .line 65
    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    .line 66
    .line 67
    .line 68
    move-result-object p1

    .line 69
    invoke-virtual {p1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 70
    .line 71
    .line 72
    :cond_1
    return-void
.end method

.method public final b()V
    .locals 31

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    const/4 v1, 0x3

    .line 4
    const/4 v2, 0x0

    .line 5
    const/4 v4, 0x4

    .line 6
    iget-object v8, v0, Lk90;->n:Landroidx/appcompat/app/d;

    .line 7
    .line 8
    if-eqz v8, :cond_0

    .line 9
    .line 10
    invoke-virtual {v8}, Landroid/app/Dialog;->isShowing()Z

    .line 11
    .line 12
    .line 13
    move-result v8

    .line 14
    if-eqz v8, :cond_0

    .line 15
    .line 16
    return-void

    .line 17
    :cond_0
    const-class v8, Landroid/app/Activity;

    .line 18
    .line 19
    iget-object v9, v0, Lk90;->p:Landroid/content/Context;

    .line 20
    .line 21
    invoke-static {v9, v8}, Lcom/mxtech/app/Apps;->e(Landroid/content/Context;Ljava/lang/Class;)Landroid/app/Activity;

    .line 22
    .line 23
    .line 24
    move-result-object v8

    .line 25
    if-eqz v8, :cond_1

    .line 26
    .line 27
    invoke-virtual {v8}, Landroid/app/Activity;->isFinishing()Z

    .line 28
    .line 29
    .line 30
    move-result v8

    .line 31
    if-eqz v8, :cond_1

    .line 32
    .line 33
    goto/16 :goto_17

    .line 34
    .line 35
    :cond_1
    new-instance v8, Landroidx/appcompat/app/d$a;

    .line 36
    .line 37
    invoke-direct {v8, v9}, Landroidx/appcompat/app/d$a;-><init>(Landroid/content/Context;)V

    .line 38
    .line 39
    .line 40
    iget-object v10, v8, Landroidx/appcompat/app/d$a;->d:Landroidx/appcompat/app/AlertController$b;

    .line 41
    .line 42
    const/4 v11, 0x0

    .line 43
    iput-object v11, v10, Landroidx/appcompat/app/AlertController$b;->d:Ljava/lang/CharSequence;

    .line 44
    .line 45
    iput-object v11, v10, Landroidx/appcompat/app/AlertController$b;->c:Landroid/graphics/drawable/Drawable;

    .line 46
    .line 47
    iget-object v12, v0, Lk90;->k:Lp90;

    .line 48
    .line 49
    if-eqz v12, :cond_2

    .line 50
    .line 51
    goto :goto_0

    .line 52
    :cond_2
    move-object v12, v0

    .line 53
    :goto_0
    invoke-virtual {v8, v11, v12}, Landroidx/appcompat/app/d$a;->g(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)V

    .line 54
    .line 55
    .line 56
    iput-object v11, v10, Landroidx/appcompat/app/AlertController$b;->i:Ljava/lang/CharSequence;

    .line 57
    .line 58
    iput-object v0, v10, Landroidx/appcompat/app/AlertController$b;->j:Landroid/content/DialogInterface$OnClickListener;

    .line 59
    .line 60
    iput-object v8, v0, Lk90;->d:Landroidx/appcompat/app/d$a;

    .line 61
    .line 62
    iget v8, v0, Lk90;->e:I

    .line 63
    .line 64
    if-nez v8, :cond_3

    .line 65
    .line 66
    move-object v8, v11

    .line 67
    goto :goto_1

    .line 68
    :cond_3
    iget-object v8, v10, Landroidx/appcompat/app/AlertController$b;->a:Landroid/view/ContextThemeWrapper;

    .line 69
    .line 70
    invoke-static {v8}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    .line 71
    .line 72
    .line 73
    move-result-object v8

    .line 74
    iget v10, v0, Lk90;->e:I

    .line 75
    .line 76
    invoke-virtual {v8, v10, v11}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 77
    .line 78
    .line 79
    move-result-object v8

    .line 80
    :goto_1
    if-eqz v8, :cond_21

    .line 81
    .line 82
    move-object v10, v0

    .line 83
    check-cast v10, Lp90;

    .line 84
    .line 85
    const v12, 0x102000b

    .line 86
    .line 87
    .line 88
    invoke-virtual {v8, v12}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 89
    .line 90
    .line 91
    move-result-object v12

    .line 92
    if-eqz v12, :cond_6

    .line 93
    .line 94
    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 95
    .line 96
    .line 97
    move-result v13

    .line 98
    if-nez v13, :cond_5

    .line 99
    .line 100
    instance-of v13, v12, Landroid/widget/TextView;

    .line 101
    .line 102
    if-eqz v13, :cond_4

    .line 103
    .line 104
    move-object v13, v12

    .line 105
    check-cast v13, Landroid/widget/TextView;

    .line 106
    .line 107
    invoke-virtual {v13, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 108
    .line 109
    .line 110
    :cond_4
    const/4 v11, 0x0

    .line 111
    goto :goto_2

    .line 112
    :cond_5
    const/16 v11, 0x8

    .line 113
    .line 114
    :goto_2
    invoke-virtual {v12}, Landroid/view/View;->getVisibility()I

    .line 115
    .line 116
    .line 117
    move-result v13

    .line 118
    if-eq v13, v11, :cond_6

    .line 119
    .line 120
    invoke-virtual {v12, v11}, Landroid/view/View;->setVisibility(I)V

    .line 121
    .line 122
    .line 123
    :cond_6
    const v11, 0x7f0a064c

    .line 124
    .line 125
    .line 126
    invoke-virtual {v8, v11}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 127
    .line 128
    .line 129
    move-result-object v11

    .line 130
    check-cast v11, Landroidx/recyclerview/widget/RecyclerView;

    .line 131
    .line 132
    iput-object v11, v10, Lp90;->q:Landroidx/recyclerview/widget/RecyclerView;

    .line 133
    .line 134
    iget-object v11, v10, Lk90;->p:Landroid/content/Context;

    .line 135
    .line 136
    invoke-virtual {v11}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 137
    .line 138
    .line 139
    move-result-object v12

    .line 140
    invoke-virtual {v12}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    .line 141
    .line 142
    .line 143
    move-result-object v12

    .line 144
    iget v12, v12, Landroid/content/res/Configuration;->orientation:I

    .line 145
    .line 146
    invoke-virtual {v10, v12}, Lp90;->d(I)V

    .line 147
    .line 148
    .line 149
    iget-object v12, v10, Lp90;->r:Ly90;

    .line 150
    .line 151
    iput-boolean v2, v12, Ly90;->e:Z

    .line 152
    .line 153
    iput-boolean v2, v12, Ly90;->f:Z

    .line 154
    .line 155
    iget-object v13, v12, Ly90;->a:Ljava/util/ArrayList;

    .line 156
    .line 157
    invoke-virtual {v13}, Ljava/util/ArrayList;->isEmpty()Z

    .line 158
    .line 159
    .line 160
    move-result v14

    .line 161
    if-nez v14, :cond_7

    .line 162
    .line 163
    invoke-virtual {v13}, Ljava/util/ArrayList;->clear()V

    .line 164
    .line 165
    .line 166
    :cond_7
    iget-object v14, v12, Ly90;->c:Ljava/util/HashMap;

    .line 167
    .line 168
    if-eqz v14, :cond_8

    .line 169
    .line 170
    invoke-virtual {v14}, Ljava/util/HashMap;->clear()V

    .line 171
    .line 172
    .line 173
    :cond_8
    const v14, 0x7f1208dc

    .line 174
    .line 175
    .line 176
    const v15, 0x7f1208d9

    .line 177
    .line 178
    .line 179
    const v5, 0x7f1208dd

    .line 180
    .line 181
    .line 182
    filled-new-array {v14, v15, v5}, [I

    .line 183
    .line 184
    .line 185
    move-result-object v5

    .line 186
    const-string v14, "list.view"

    .line 187
    .line 188
    const-string v15, "grid"

    .line 189
    .line 190
    const-string v3, "list.sorts"

    .line 191
    .line 192
    filled-new-array {v14, v15, v3}, [Ljava/lang/String;

    .line 193
    .line 194
    .line 195
    move-result-object v3

    .line 196
    const v14, 0x7f12026b

    .line 197
    .line 198
    .line 199
    const v15, 0x7f12016f

    .line 200
    .line 201
    .line 202
    const v6, 0x7f12016b

    .line 203
    .line 204
    .line 205
    filled-new-array {v14, v15, v6}, [I

    .line 206
    .line 207
    .line 208
    move-result-object v6

    .line 209
    const-string v14, "respect_nomedia"

    .line 210
    .line 211
    const-string v15, "show_hidden"

    .line 212
    .line 213
    const-string v7, "list.draw_playtime_over_thumbnail"

    .line 214
    .line 215
    filled-new-array {v7, v15, v14}, [Ljava/lang/String;

    .line 216
    .line 217
    .line 218
    move-result-object v14

    .line 219
    invoke-static {}, LD90;->e()V

    .line 220
    .line 221
    .line 222
    const/4 v15, 0x0

    .line 223
    :goto_3
    invoke-static {}, LNR0;->p()[[[I

    .line 224
    .line 225
    .line 226
    if-ge v15, v1, :cond_d

    .line 227
    .line 228
    new-instance v1, LJ90;

    .line 229
    .line 230
    invoke-direct {v1}, LJ90;-><init>()V

    .line 231
    .line 232
    .line 233
    aget-object v2, v3, v15

    .line 234
    .line 235
    iput-object v2, v1, LC90;->g:Ljava/lang/String;

    .line 236
    .line 237
    sget-object v2, LF90;->d:LF90;

    .line 238
    .line 239
    iput-object v2, v1, LC90;->e:LF90;

    .line 240
    .line 241
    aget v2, v5, v15

    .line 242
    .line 243
    iput v2, v1, LJ90;->h:I

    .line 244
    .line 245
    invoke-static {}, LNR0;->p()[[[I

    .line 246
    .line 247
    .line 248
    move-result-object v2

    .line 249
    aget-object v2, v2, v15

    .line 250
    .line 251
    move-object/from16 v17, v3

    .line 252
    .line 253
    array-length v3, v2

    .line 254
    if-ne v3, v4, :cond_c

    .line 255
    .line 256
    const/4 v3, 0x0

    .line 257
    aget-object v4, v2, v3

    .line 258
    .line 259
    const/4 v3, 0x1

    .line 260
    aget-object v18, v2, v3

    .line 261
    .line 262
    const/4 v3, 0x2

    .line 263
    aget-object v19, v2, v3

    .line 264
    .line 265
    const/4 v3, 0x3

    .line 266
    aget-object v2, v2, v3

    .line 267
    .line 268
    move-object/from16 v20, v5

    .line 269
    .line 270
    const/4 v3, 0x0

    .line 271
    :goto_4
    array-length v5, v4

    .line 272
    if-ge v3, v5, :cond_b

    .line 273
    .line 274
    new-instance v5, Lm90;

    .line 275
    .line 276
    invoke-direct {v5}, Lm90;-><init>()V

    .line 277
    .line 278
    .line 279
    move-object/from16 v21, v9

    .line 280
    .line 281
    aget v9, v4, v3

    .line 282
    .line 283
    iput v9, v5, Lm90;->a:I

    .line 284
    .line 285
    aget v9, v18, v3

    .line 286
    .line 287
    iput v9, v5, Lm90;->b:I

    .line 288
    .line 289
    aget v9, v19, v3

    .line 290
    .line 291
    iput v9, v5, Lm90;->c:I

    .line 292
    .line 293
    aget v9, v2, v3

    .line 294
    .line 295
    move-object/from16 v22, v2

    .line 296
    .line 297
    const/4 v2, 0x1

    .line 298
    if-ne v9, v2, :cond_9

    .line 299
    .line 300
    const/4 v2, 0x1

    .line 301
    goto :goto_5

    .line 302
    :cond_9
    const/4 v2, 0x0

    .line 303
    :goto_5
    iput-boolean v2, v5, Lm90;->d:Z

    .line 304
    .line 305
    iget-object v2, v1, LJ90;->i:Ljava/util/ArrayList;

    .line 306
    .line 307
    if-nez v2, :cond_a

    .line 308
    .line 309
    new-instance v2, Ljava/util/ArrayList;

    .line 310
    .line 311
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 312
    .line 313
    .line 314
    iput-object v2, v1, LJ90;->i:Ljava/util/ArrayList;

    .line 315
    .line 316
    :cond_a
    iget-object v2, v1, LJ90;->i:Ljava/util/ArrayList;

    .line 317
    .line 318
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 319
    .line 320
    .line 321
    const/4 v2, 0x1

    .line 322
    add-int/2addr v3, v2

    .line 323
    move-object/from16 v9, v21

    .line 324
    .line 325
    move-object/from16 v2, v22

    .line 326
    .line 327
    goto :goto_4

    .line 328
    :cond_b
    :goto_6
    move-object/from16 v21, v9

    .line 329
    .line 330
    const/4 v2, 0x1

    .line 331
    goto :goto_7

    .line 332
    :cond_c
    move-object/from16 v20, v5

    .line 333
    .line 334
    goto :goto_6

    .line 335
    :goto_7
    invoke-virtual {v13, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 336
    .line 337
    .line 338
    add-int/2addr v15, v2

    .line 339
    move-object/from16 v3, v17

    .line 340
    .line 341
    move-object/from16 v5, v20

    .line 342
    .line 343
    move-object/from16 v9, v21

    .line 344
    .line 345
    const/4 v1, 0x3

    .line 346
    const/4 v2, 0x0

    .line 347
    const/4 v4, 0x4

    .line 348
    goto :goto_3

    .line 349
    :cond_d
    move-object/from16 v21, v9

    .line 350
    .line 351
    new-instance v1, Lw90;

    .line 352
    .line 353
    invoke-direct {v1}, Lw90;-><init>()V

    .line 354
    .line 355
    .line 356
    const-string v2, "list.fields.2"

    .line 357
    .line 358
    iput-object v2, v1, LC90;->g:Ljava/lang/String;

    .line 359
    .line 360
    sget-object v2, LF90;->e:LF90;

    .line 361
    .line 362
    iput-object v2, v1, LC90;->e:LF90;

    .line 363
    .line 364
    sget-boolean v2, LV90;->l:Z

    .line 365
    .line 366
    iput-boolean v2, v1, Lw90;->h:Z

    .line 367
    .line 368
    const v2, 0x7f120305

    .line 369
    .line 370
    .line 371
    iput v2, v1, Lw90;->i:I

    .line 372
    .line 373
    const/16 v2, 0xf

    .line 374
    .line 375
    new-array v3, v2, [I

    .line 376
    .line 377
    fill-array-data v3, :array_0

    .line 378
    .line 379
    .line 380
    new-array v4, v2, [I

    .line 381
    .line 382
    fill-array-data v4, :array_1

    .line 383
    .line 384
    .line 385
    new-array v2, v2, [I

    .line 386
    .line 387
    fill-array-data v2, :array_2

    .line 388
    .line 389
    .line 390
    sget v5, LV90;->e:I

    .line 391
    invoke-static {v5}, Lcom/ds/player/MkvMediaHelper;->buildFieldCheckedArray(I)[I

    move-result-object v5

    .line 483
    const/4 v9, 0x4

    .line 484
    new-array v9, v9, [[I

    .line 485
    .line 486
    const/4 v15, 0x0

    .line 487
    aput-object v3, v9, v15

    .line 488
    .line 489
    const/4 v3, 0x1

    .line 490
    aput-object v4, v9, v3

    .line 491
    .line 492
    const/4 v4, 0x2

    .line 493
    aput-object v2, v9, v4

    .line 494
    .line 495
    const/4 v2, 0x3

    .line 496
    aput-object v5, v9, v2

    .line 497
    .line 498
    aget-object v5, v9, v15

    .line 499
    .line 500
    aget-object v15, v9, v3

    .line 501
    .line 502
    aget-object v3, v9, v4

    .line 503
    .line 504
    aget-object v2, v9, v2

    .line 505
    .line 506
    const/4 v4, 0x0

    .line 507
    :goto_11
    array-length v9, v5

    .line 508
    if-ge v4, v9, :cond_19

    .line 509
    .line 510
    new-instance v9, Lm90;

    .line 511
    .line 512
    invoke-direct {v9}, Lm90;-><init>()V

    .line 513
    .line 514
    .line 515
    aget v0, v5, v4

    .line 516
    .line 517
    iput v0, v9, Lm90;->a:I

    .line 518
    .line 519
    aget v0, v15, v4

    .line 520
    .line 521
    iput v0, v9, Lm90;->b:I

    .line 522
    .line 523
    aget v0, v3, v4

    .line 524
    .line 525
    iput v0, v9, Lm90;->c:I

    .line 526
    .line 527
    aget v0, v2, v4

    .line 528
    .line 529
    move-object/from16 v16, v2

    .line 530
    .line 531
    const/4 v2, 0x1

    .line 532
    if-ne v0, v2, :cond_17

    .line 533
    .line 534
    const/4 v0, 0x1

    .line 535
    goto :goto_12

    .line 536
    :cond_17
    const/4 v0, 0x0

    .line 537
    :goto_12
    iput-boolean v0, v9, Lm90;->d:Z

    .line 538
    .line 539
    iget-object v0, v1, Lw90;->j:Ljava/util/ArrayList;

    .line 540
    .line 541
    if-nez v0, :cond_18

    .line 542
    .line 543
    new-instance v0, Ljava/util/ArrayList;

    .line 544
    .line 545
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 546
    .line 547
    .line 548
    iput-object v0, v1, Lw90;->j:Ljava/util/ArrayList;

    .line 549
    .line 550
    :cond_18
    iget-object v0, v1, Lw90;->j:Ljava/util/ArrayList;

    .line 551
    .line 552
    invoke-virtual {v0, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 553
    .line 554
    .line 555
    const/4 v0, 0x1

    .line 556
    add-int/2addr v4, v0

    .line 557
    move-object/from16 v0, p0

    .line 558
    .line 559
    move-object/from16 v2, v16

    .line 560
    .line 561
    goto :goto_11

    .line 562
    :cond_19
    invoke-virtual {v13, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 563
    .line 564
    .line 565
    new-instance v0, Lf90;

    .line 566
    .line 567
    invoke-direct {v0}, Lf90;-><init>()V

    .line 568
    .line 569
    .line 570
    const v1, 0x7f12046e

    .line 571
    .line 572
    .line 573
    iput v1, v0, Lf90;->h:I

    .line 574
    .line 575
    const/4 v3, 0x0

    .line 576
    :goto_13
    array-length v1, v6

    .line 577
    if-ge v3, v1, :cond_1d

    .line 578
    .line 579
    new-instance v1, LC90;

    .line 580
    .line 581
    invoke-direct {v1}, LC90;-><init>()V

    .line 582
    .line 583
    .line 584
    sget-object v2, LF90;->k:LF90;

    .line 585
    .line 586
    iput-object v2, v1, LC90;->e:LF90;

    .line 587
    .line 588
    aget-object v2, v14, v3

    .line 589
    .line 590
    iput-object v2, v1, LC90;->g:Ljava/lang/String;

    .line 591
    .line 592
    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 593
    .line 594
    .line 595
    move-result v2

    .line 596
    if-eqz v2, :cond_1a

    .line 597
    .line 598
    sget-boolean v2, LV90;->l:Z

    .line 599
    .line 600
    iput-boolean v2, v1, LC90;->f:Z

    .line 601
    .line 602
    :cond_1a
    aget v2, v6, v3

    .line 603
    .line 604
    iput v2, v1, Lm90;->b:I

    .line 605
    .line 606
    sget-boolean v2, LV90;->f:Z

    .line 607
    .line 608
    sget-boolean v4, LV90;->w0:Z

    .line 609
    .line 610
    sget-boolean v5, LV90;->v0:Z

    .line 611
    .line 612
    filled-new-array {v2, v4, v5}, [I

    .line 613
    .line 614
    .line 615
    move-result-object v2

    .line 616
    aget v2, v2, v3

    .line 617
    .line 618
    const/4 v4, 0x1

    .line 619
    if-ne v2, v4, :cond_1b

    .line 620
    .line 621
    const/4 v2, 0x1

    .line 622
    goto :goto_14

    .line 623
    :cond_1b
    const/4 v2, 0x0

    .line 624
    :goto_14
    iput-boolean v2, v1, Lm90;->d:Z

    .line 625
    .line 626
    iget-object v2, v0, Lf90;->i:Ljava/util/ArrayList;

    .line 627
    .line 628
    if-nez v2, :cond_1c

    .line 629
    .line 630
    new-instance v2, Ljava/util/ArrayList;

    .line 631
    .line 632
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 633
    .line 634
    .line 635
    iput-object v2, v0, Lf90;->i:Ljava/util/ArrayList;

    .line 636
    .line 637
    :cond_1c
    iget-object v2, v0, Lf90;->i:Ljava/util/ArrayList;

    .line 638
    .line 639
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 640
    .line 641
    .line 642
    const/4 v1, 0x1

    .line 643
    add-int/2addr v3, v1

    .line 644
    goto :goto_13

    .line 645
    :cond_1d
    invoke-virtual {v13, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 646
    .line 647
    .line 648
    iget-object v0, v12, Ly90;->b:Lp90;

    .line 649
    .line 650
    if-eqz v0, :cond_20

    .line 651
    .line 652
    invoke-virtual {v13}, Ljava/util/ArrayList;->size()I

    .line 653
    .line 654
    .line 655
    move-result v1

    .line 656
    if-lez v1, :cond_20

    .line 657
    .line 658
    iget-object v1, v0, Lp90;->r:Ly90;

    .line 659
    .line 660
    iget-object v1, v1, Ly90;->a:Ljava/util/ArrayList;

    .line 661
    .line 662
    iput-object v1, v0, Lp90;->x:Ljava/util/ArrayList;

    .line 663
    .line 664
    iget-object v2, v0, Lp90;->t:LO30;

    .line 665
    .line 666
    if-eqz v2, :cond_20

    .line 667
    .line 668
    iget-object v2, v0, Lp90;->q:Landroidx/recyclerview/widget/RecyclerView;

    .line 669
    .line 670
    if-nez v2, :cond_1e

    .line 671
    .line 672
    goto :goto_15

    .line 673
    :cond_1e
    invoke-static {v1}, LDN0;->u(Ljava/util/Collection;)Z

    .line 674
    .line 675
    .line 676
    move-result v1

    .line 677
    if-eqz v1, :cond_1f

    .line 678
    .line 679
    goto :goto_15

    .line 680
    :cond_1f
    iget-object v1, v0, Lk90;->p:Landroid/content/Context;

    .line 681
    .line 682
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 683
    .line 684
    .line 685
    move-result-object v1

    .line 686
    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    .line 687
    .line 688
    .line 689
    move-result-object v1

    .line 690
    iget v1, v1, Landroid/content/res/Configuration;->orientation:I

    .line 691
    .line 692
    invoke-virtual {v0, v1}, Lp90;->e(I)V

    .line 693
    .line 694
    .line 695
    :cond_20
    :goto_15
    const v0, 0x7f0a08ee

    .line 696
    .line 697
    .line 698
    invoke-virtual {v8, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 699
    .line 700
    .line 701
    move-result-object v0

    .line 702
    check-cast v0, Landroid/widget/TextView;

    .line 703
    .line 704
    iput-object v0, v10, Lp90;->A:Landroid/widget/TextView;

    .line 705
    .line 706
    const v0, 0x7f0a08c3

    .line 707
    .line 708
    .line 709
    invoke-virtual {v8, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 710
    .line 711
    .line 712
    move-result-object v0

    .line 713
    check-cast v0, Landroid/widget/TextView;

    .line 714
    .line 715
    iput-object v0, v10, Lp90;->B:Landroid/widget/TextView;

    .line 716
    .line 717
    const v1, 0x7f090004

    .line 718
    .line 719
    .line 720
    invoke-static {v11, v1}, Ljk0;->c(Landroid/content/Context;I)Landroid/graphics/Typeface;

    .line 721
    .line 722
    .line 723
    move-result-object v1

    .line 724
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 725
    .line 726
    .line 727
    iget-object v0, v10, Lp90;->A:Landroid/widget/TextView;

    .line 728
    .line 729
    invoke-virtual {v0, v10}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 730
    .line 731
    .line 732
    iget-object v0, v10, Lp90;->B:Landroid/widget/TextView;

    .line 733
    .line 734
    invoke-virtual {v0, v10}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 735
    .line 736
    .line 737
    move-object/from16 v0, p0

    .line 738
    .line 739
    iget-object v1, v0, Lk90;->d:Landroidx/appcompat/app/d$a;

    .line 740
    .line 741
    invoke-virtual {v1, v8}, Landroidx/appcompat/app/d$a;->l(Landroid/view/View;)V

    .line 742
    .line 743
    .line 744
    goto :goto_16

    .line 745
    :cond_21
    move-object/from16 v21, v9

    .line 746
    .line 747
    iget-object v1, v0, Lk90;->d:Landroidx/appcompat/app/d$a;

    .line 748
    .line 749
    iget-object v1, v1, Landroidx/appcompat/app/d$a;->d:Landroidx/appcompat/app/AlertController$b;

    .line 750
    .line 751
    iput-object v11, v1, Landroidx/appcompat/app/AlertController$b;->f:Ljava/lang/CharSequence;

    .line 752
    .line 753
    :goto_16
    iget-object v1, v0, Lk90;->d:Landroidx/appcompat/app/d$a;

    .line 754
    .line 755
    invoke-virtual {v1}, Landroidx/appcompat/app/d$a;->a()Landroidx/appcompat/app/d;

    .line 756
    .line 757
    .line 758
    move-result-object v1

    .line 759
    iput-object v1, v0, Lk90;->n:Landroidx/appcompat/app/d;

    .line 760
    .line 761
    const/4 v2, 0x0

    .line 762
    invoke-virtual {v1, v2}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 763
    .line 764
    .line 765
    invoke-virtual {v1, v0}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 766
    .line 767
    .line 768
    invoke-virtual {v1, v0}, Landroid/app/Dialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 769
    .line 770
    .line 771
    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    .line 772
    .line 773
    .line 774
    invoke-virtual/range {v21 .. v21}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 775
    .line 776
    .line 777
    move-result-object v1

    .line 778
    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    .line 779
    .line 780
    .line 781
    move-result-object v1

    .line 782
    iget v1, v1, Landroid/content/res/Configuration;->orientation:I

    .line 783
    .line 784
    invoke-virtual {v0, v1}, Lk90;->a(I)V

    .line 785
    .line 786
    .line 787
    :goto_17
    return-void

    .line 788
    nop

    .line 789
    :array_0
    .array-data 4
        0x1
        0x100
        0x10
        0x20
        0x40
        0x80
        0x8
        0x2
        0x4
        0x200
        0x400
        0x800
        0x1000
        0x2000
        0x4000
    .end array-data

    .line 790
    .line 791
    .line 792
    .line 793
    .line 794
    .line 795
    .line 796
    .line 797
    .line 798
    .line 799
    .line 800
    .line 801
    .line 802
    .line 803
    .line 804
    .line 805
    .line 806
    .line 807
    .line 808
    .line 809
    .line 810
    .line 811
    :array_1
    .array-data 4
        0x7f12080e
        0x7f12023f
        0x7f12030e
        0x7f1208eb
        0x7f120241
        0x7f120331
        0x7f120246
        0x7f120242
        0x7f12022b
        0x7f12091c
        0x7f12091d
        0x7f12091e
        0x7f12091f
        0x7f120920
        0x7f120921
    .end array-data

    .line 812
    .line 813
    .line 814
    .line 815
    .line 816
    .line 817
    .line 818
    .line 819
    .line 820
    .line 821
    .line 822
    .line 823
    .line 824
    .line 825
    .line 826
    .line 827
    .line 828
    .line 829
    .line 830
    .line 831
    .line 832
    .line 833
    :array_2
    .array-data 4
        0x7f080165
        0x7f080165
        0x7f080165
        0x7f080165
        0x7f080165
        0x7f080165
        0x7f080165
        0x7f080165
        0x7f080165
        0x7f080165
        0x7f080165
        0x7f080165
        0x7f080165
        0x7f080165
        0x7f080165
    .end array-data
.end method

.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1
    return-void
.end method

.method public final onShow(Landroid/content/DialogInterface;)V
    .locals 0

    .line 1
    return-void
.end method
