.class public final LhA;
.super LCc0;
.source "FileEntry.java"

# interfaces
.implements LFX$g;
.implements LAK;


# static fields
.field public static final R:[Ljava/lang/String;

.field public static final S:[I

.field public static final T:[Ljava/lang/String;


# instance fields
.field public final F:Lcom/mxtech/media/directory/MediaFile;

.field public G:Z

.field public H:B

.field public I:B

.field public J:B

.field public K:I

.field public L:[Lcom/mxtech/media/directory/MediaFile;

.field public M:I

.field public N:I

.field public O:Z

.field public P:Lcom/mxtech/media/directory/MediaFile;

.field public Q:LmX;


# direct methods
.method static constructor <clinit>()V
    .locals 25

    .line 1
    const-string v9, "PJS"

    .line 2
    .line 3
    const-string v10, "PGS"

    .line 4
    .line 5
    const-string v0, "SRT"

    .line 6
    .line 7
    const-string v1, "SSA"

    .line 8
    .line 9
    const-string v2, "SUB"

    .line 10
    .line 11
    const-string v3, "SMI"

    .line 12
    .line 13
    const-string v4, "TXT"

    .line 14
    .line 15
    const-string v5, "SUB"

    .line 16
    .line 17
    const-string v6, "MPL"

    .line 18
    .line 19
    const-string v7, "VTT"

    .line 20
    .line 21
    const-string v8, "PSB"

    .line 22
    .line 23
    filled-new-array/range {v0 .. v10}, [Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object v0

    .line 27
    sput-object v0, LhA;->R:[Ljava/lang/String;

    .line 28
    .line 29
    const/16 v0, 0x18

    .line 30
    .line 31
    new-array v0, v0, [I

    .line 32
    .line 33
    fill-array-data v0, :array_0

    .line 34
    .line 35
    .line 36
    sput-object v0, LhA;->S:[I

    .line 37
    .line 38
    const/16 v23, 0x0

    .line 39
    .line 40
    const/16 v24, 0x0

    .line 41
    .line 42
    const-string v1, "DVD"

    .line 43
    .line 44
    const-string v2, "DVB"

    .line 45
    .line 46
    const-string v3, "TXT"

    .line 47
    .line 48
    const-string v4, "XSUB"

    .line 49
    .line 50
    const-string v5, "SSA"

    .line 51
    .line 52
    const-string v6, "TXT"

    .line 53
    .line 54
    const-string v7, "PGS"

    .line 55
    .line 56
    const-string v8, "TEL"

    .line 57
    .line 58
    const-string v9, "SRT"

    .line 59
    .line 60
    const/4 v10, 0x0

    .line 61
    const/4 v11, 0x0

    .line 62
    const/4 v12, 0x0

    .line 63
    const/4 v13, 0x0

    .line 64
    const/4 v14, 0x0

    .line 65
    const/4 v15, 0x0

    .line 66
    const/16 v16, 0x0

    .line 67
    .line 68
    const-string v17, "SRT"

    .line 69
    .line 70
    const-string v18, "VTT"

    .line 71
    .line 72
    const/16 v19, 0x0

    .line 73
    .line 74
    const/16 v20, 0x0

    .line 75
    .line 76
    const/16 v21, 0x0

    .line 77
    .line 78
    const-string v22, "SSA"

    .line 79
    .line 80
    filled-new-array/range {v1 .. v24}, [Ljava/lang/String;

    .line 81
    .line 82
    .line 83
    move-result-object v0

    .line 84
    sput-object v0, LhA;->T:[Ljava/lang/String;

    .line 85
    .line 86
    return-void

    .line 87
    :array_0
    .array-data 4
        0x7f040550
        0x7f04054f
        0x7f040557
        0x7f040559
        0x7f040554
        0x7f040557
        0x7f040552
        0x7f040555
        0x7f040553
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        0x7f040553
        0x7f040558
        -0x1
        -0x1
        -0x1
        0x7f040554
        -0x1
        -0x1
    .end array-data
.end method

.method public constructor <init>(Lcom/mxtech/media/directory/MediaFile;Lcom/mxtech/videoplayer/list/MediaListFragment;)V
    .locals 2

    .line 1
    invoke-virtual {p1}, Lcom/mxtech/media/directory/MediaFile;->k()Landroid/net/Uri;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const v1, 0xff004c

    .line 6
    .line 7
    .line 8
    invoke-direct {p0, v0, p2, v1}, LLw;-><init>(Landroid/net/Uri;Lcom/mxtech/videoplayer/list/MediaListFragment;I)V

    .line 9
    .line 10
    .line 11
    const-wide/16 v0, -0x1

    .line 12
    .line 13
    iput-wide v0, p0, LCc0;->E:J

    .line 14
    .line 15
    iput-object p1, p0, LhA;->F:Lcom/mxtech/media/directory/MediaFile;

    .line 16
    .line 17
    return-void
.end method

.method public static I(LhA;Landroidx/fragment/app/m;Landroid/net/Uri;LwK;Luy;)V
    .locals 10

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    sget-object v0, LkC0;->a:Lokhttp3/g;

    .line 5
    .line 6
    invoke-static {p1}, Lf6;->t(Landroid/app/Activity;)Z

    .line 7
    .line 8
    .line 9
    move-result v0

    .line 10
    if-nez v0, :cond_0

    .line 11
    .line 12
    goto :goto_1

    .line 13
    :cond_0
    :try_start_0
    invoke-static {}, LSW;->p()LSW;

    .line 14
    .line 15
    .line 16
    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 17
    :try_start_1
    new-instance v9, LlX;

    .line 18
    .line 19
    invoke-direct {v9}, LlX;-><init>()V

    .line 20
    .line 21
    .line 22
    const/4 v8, 0x0

    .line 23
    const/4 v7, 0x7

    .line 24
    move-object v1, v9

    .line 25
    move-object v2, p2

    .line 26
    move-object v3, p3

    .line 27
    move-object v4, p4

    .line 28
    move-object v5, p0

    .line 29
    move-object v6, v0

    .line 30
    invoke-virtual/range {v1 .. v8}, LlX;->V1(Landroid/net/Uri;LwK;LxK;LAK;LSW;ILjava/lang/String;)V

    .line 31
    .line 32
    .line 33
    invoke-virtual {p1}, Landroidx/fragment/app/m;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    .line 34
    .line 35
    .line 36
    move-result-object p0

    .line 37
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 38
    .line 39
    .line 40
    new-instance p1, Landroidx/fragment/app/a;

    .line 41
    .line 42
    invoke-direct {p1, p0}, Landroidx/fragment/app/a;-><init>(Landroidx/fragment/app/FragmentManager;)V

    .line 43
    .line 44
    .line 45
    const-string p0, "entry_property_dialog"

    .line 46
    .line 47
    const/4 p2, 0x0

    .line 48
    const/4 p4, 0x1

    .line 49
    invoke-virtual {p1, p2, v9, p0, p4}, Landroidx/fragment/app/a;->e(ILandroidx/fragment/app/Fragment;Ljava/lang/String;I)V

    .line 50
    .line 51
    .line 52
    invoke-virtual {p1, p4}, Landroidx/fragment/app/a;->h(Z)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 53
    .line 54
    .line 55
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 56
    .line 57
    .line 58
    goto :goto_1

    .line 59
    :catch_0
    move-exception p0

    .line 60
    goto :goto_0

    .line 61
    :catchall_0
    move-exception p0

    .line 62
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 63
    .line 64
    .line 65
    throw p0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 66
    :goto_0
    invoke-static {p0}, Lfy0;->c(Ljava/lang/Throwable;)V

    .line 67
    .line 68
    .line 69
    invoke-interface {p3}, LwK;->close()V

    .line 70
    .line 71
    .line 72
    :goto_1
    return-void
.end method

.method public static M(Landroid/view/View;Z)V
    .locals 2

    .line 1
    const v0, 0x7f0a0509

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 5
    .line 6
    .line 7
    move-result-object v1

    .line 8
    if-eqz v1, :cond_1

    .line 9
    .line 10
    if-eqz p1, :cond_0

    .line 11
    .line 12
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    const/4 p1, 0x0

    .line 17
    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    .line 18
    .line 19
    .line 20
    goto :goto_0

    .line 21
    :cond_0
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    const/4 p1, 0x4

    .line 26
    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    .line 27
    .line 28
    .line 29
    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public final B()V
    .locals 4

    .line 1
    iget-object v0, p0, LLw;->e:Lcom/mxtech/videoplayer/list/MediaListFragment;

    .line 2
    .line 3
    iget-object v0, v0, Lcom/mxtech/videoplayer/list/MediaListFragment;->k:LPR;

    .line 4
    .line 5
    iget-object v0, v0, LPR;->m:Lcom/mxtech/videoplayer/a;

    .line 6
    .line 7
    sget-object v1, LkC0;->a:Lokhttp3/g;

    .line 8
    .line 9
    invoke-static {v0}, Lf6;->t(Landroid/app/Activity;)Z

    .line 10
    .line 11
    .line 12
    move-result v1

    .line 13
    if-nez v1, :cond_0

    .line 14
    .line 15
    return-void

    .line 16
    :cond_0
    iget-object v1, p0, LhA;->Q:LmX;

    .line 17
    .line 18
    if-eqz v1, :cond_1

    .line 19
    .line 20
    const/4 v2, 0x1

    .line 21
    iput-boolean v2, v1, LmX;->p:Z

    .line 22
    .line 23
    iget-object v1, v1, LmX;->q:Landroid/os/Handler;

    .line 24
    .line 25
    const/4 v2, 0x0

    .line 26
    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 27
    .line 28
    .line 29
    :cond_1
    new-instance v1, LmX;

    .line 30
    .line 31
    iget-object v2, p0, LhA;->F:Lcom/mxtech/media/directory/MediaFile;

    .line 32
    .line 33
    iget-object v2, v2, Lcom/mxtech/media/directory/MediaFile;->d:Ljava/lang/String;

    .line 34
    .line 35
    new-instance v3, LhA$a;

    .line 36
    .line 37
    invoke-direct {v3, p0, v0}, LhA$a;-><init>(LhA;Landroidx/fragment/app/m;)V

    .line 38
    .line 39
    .line 40
    invoke-direct {v1, v0, v2, v3}, LmX;-><init>(Landroid/app/Activity;Ljava/lang/String;LmX$a;)V

    .line 41
    .line 42
    .line 43
    iput-object v1, p0, LhA;->Q:LmX;

    .line 44
    .line 45
    invoke-virtual {v1}, LmX;->b()V

    .line 46
    .line 47
    .line 48
    return-void
.end method

.method public final G(Ljava/util/AbstractList;)I
    .locals 1

    .line 1
    iget-object v0, p0, LLw;->k:Landroid/net/Uri;

    .line 2
    .line 3
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    iget-byte p1, p0, LhA;->H:B

    .line 7
    .line 8
    if-lez p1, :cond_0

    .line 9
    .line 10
    const/4 p1, 0x2

    .line 11
    return p1

    .line 12
    :cond_0
    iget-byte p1, p0, LhA;->I:B

    .line 13
    .line 14
    if-lez p1, :cond_1

    .line 15
    .line 16
    const/4 p1, 0x1

    .line 17
    return p1

    .line 18
    :cond_1
    const/4 p1, 0x0

    .line 19
    invoke-super {p0, p1}, LCc0;->G(Ljava/util/AbstractList;)I

    .line 20
    .line 21
    .line 22
    move-result p1

    .line 23
    return p1
.end method

.method public final J()V
    .locals 6

    .line 1
    iget-boolean v0, p0, LhA;->G:Z

    .line 2
    .line 3
    if-nez v0, :cond_9

    .line 4
    .line 5
    iget v0, p0, LhA;->M:I

    .line 6
    .line 7
    if-nez v0, :cond_9

    .line 8
    .line 9
    iget v0, p0, LhA;->N:I

    .line 10
    .line 11
    if-nez v0, :cond_9

    .line 12
    .line 13
    sget v0, LV90;->e:I

    .line 14
    .line 15
    const/4 v1, 0x1

    .line 16
    and-int/2addr v0, v1

    .line 17
    const/4 v2, 0x0

    .line 18
    const/4 v3, 0x0

    .line 19
    if-eqz v0, :cond_1

    .line 20
    .line 21
    sget-object v0, Lcom/mxtech/videoplayer/L;->r:LAw0;

    .line 22
    .line 23
    iget-object v4, p0, LLw;->k:Landroid/net/Uri;

    .line 24
    .line 25
    iget-object v5, p0, LhA;->P:Lcom/mxtech/media/directory/MediaFile;

    .line 26
    .line 27
    invoke-virtual {v0, v4, v5}, LAw0;->b(Landroid/net/Uri;Lcom/mxtech/media/directory/MediaFile;)LBw0;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    if-eqz v0, :cond_0

    .line 32
    .line 33
    iget-boolean v4, v0, LBw0;->a:Z

    .line 34
    .line 35
    if-nez v4, :cond_2

    .line 36
    .line 37
    :cond_0
    const/4 v2, 0x1

    .line 38
    goto :goto_0

    .line 39
    :cond_1
    move-object v0, v3

    .line 40
    :cond_2
    :goto_0
    if-eqz v2, :cond_4

    .line 41
    .line 42
    iget-object v2, p0, LhA;->P:Lcom/mxtech/media/directory/MediaFile;

    .line 43
    .line 44
    if-eqz v2, :cond_3

    .line 45
    .line 46
    const/4 v2, 0x5

    .line 47
    goto :goto_1

    .line 48
    :cond_3
    const/4 v2, 0x1

    .line 49
    :goto_1
    iget-boolean v4, p0, LhA;->O:Z

    .line 50
    .line 51
    if-nez v4, :cond_5

    .line 52
    .line 53
    or-int/lit8 v2, v2, 0x2

    .line 54
    .line 55
    goto :goto_2

    .line 56
    :cond_4
    const/4 v2, 0x1

    .line 57
    :cond_5
    :goto_2
    sget v4, LV90;->e:I

    .line 58
    .line 59
    and-int/2addr v4, v1

    .line 60
    if-eqz v4, :cond_8

    .line 61
    .line 62
    if-eqz v0, :cond_6

    .line 63
    .line 64
    iget-object v0, v0, LBw0;->c:Landroid/graphics/Bitmap;

    .line 65
    .line 66
    if-eqz v0, :cond_6

    .line 67
    .line 68
    move-object v3, v0

    .line 69
    goto :goto_3

    .line 70
    :cond_6
    and-int/lit8 v0, v2, 0x6

    .line 71
    .line 72
    if-nez v0, :cond_8

    .line 73
    .line 74
    iget-object v0, p0, LhA;->P:Lcom/mxtech/media/directory/MediaFile;

    .line 75
    .line 76
    if-eqz v0, :cond_7

    .line 77
    .line 78
    or-int/lit8 v2, v2, 0x4

    .line 79
    .line 80
    :cond_7
    iget-boolean v0, p0, LhA;->O:Z

    .line 81
    .line 82
    if-nez v0, :cond_8

    .line 83
    .line 84
    or-int/lit8 v2, v2, 0x2

    .line 85
    .line 86
    :cond_8
    :goto_3
    invoke-virtual {p0, v2, v3, v1}, LhA;->L(ILandroid/graphics/Bitmap;Z)V

    .line 87
    .line 88
    .line 89
    :cond_9
    return-void
.end method

.method public final K()V
    .locals 4

    .line 1
    iget-object v0, p0, LLw;->e:Lcom/mxtech/videoplayer/list/MediaListFragment;

    .line 2
    .line 3
    iget-boolean v1, v0, Lcom/mxtech/videoplayer/list/MediaListFragment;->z:Z

    .line 4
    .line 5
    if-nez v1, :cond_1

    .line 6
    .line 7
    iget-object v1, v0, Lcom/mxtech/videoplayer/list/MediaListFragment;->A:Lcom/mxtech/videoplayer/list/a;

    .line 8
    .line 9
    if-eqz v1, :cond_1

    .line 10
    .line 11
    iget-object v1, v0, Lcom/mxtech/videoplayer/list/MediaListFragment;->t:Lcom/mxtech/videoplayer/widget/RecyclerViewEmptySupport;

    .line 12
    .line 13
    if-eqz v1, :cond_1

    .line 14
    .line 15
    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView;->O()Z

    .line 16
    .line 17
    .line 18
    move-result v1

    .line 19
    if-eqz v1, :cond_0

    .line 20
    .line 21
    iget-object v1, v0, Lcom/mxtech/videoplayer/list/MediaListFragment;->t:Lcom/mxtech/videoplayer/widget/RecyclerViewEmptySupport;

    .line 22
    .line 23
    new-instance v2, LJk;

    .line 24
    .line 25
    const/4 v3, 0x1

    .line 26
    invoke-direct {v2, v0, v3, p0}, LJk;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    .line 27
    .line 28
    .line 29
    invoke-virtual {v1, v2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 30
    .line 31
    .line 32
    goto :goto_0

    .line 33
    :cond_0
    iget-object v0, v0, Lcom/mxtech/videoplayer/list/MediaListFragment;->A:Lcom/mxtech/videoplayer/list/a;

    .line 34
    .line 35
    invoke-virtual {v0, p0}, Lcom/mxtech/videoplayer/list/a;->x(LhA;)V

    .line 36
    .line 37
    .line 38
    :cond_1
    :goto_0
    return-void
.end method

.method public final L(ILandroid/graphics/Bitmap;Z)V
    .locals 17

    .line 1
    move-object/from16 v10, p0

    .line 2
    .line 3
    move/from16 v11, p1

    .line 4
    .line 5
    sget v0, LV90;->e:I

    .line 6
    .line 7
    const/4 v12, 0x1

    .line 8
    and-int/2addr v0, v12

    .line 9
    iget-object v7, v10, LLw;->e:Lcom/mxtech/videoplayer/list/MediaListFragment;

    .line 10
    .line 11
    const/4 v1, 0x2

    .line 12
    if-eqz v0, :cond_6

    .line 13
    .line 14
    if-nez p3, :cond_6

    .line 15
    .line 16
    iget-object v4, v10, LhA;->P:Lcom/mxtech/media/directory/MediaFile;

    .line 17
    .line 18
    sget v0, LV90;->g:I

    .line 19
    .line 20
    if-ne v0, v1, :cond_0

    .line 21
    .line 22
    iget v0, v10, LCc0;->y:I

    .line 23
    .line 24
    invoke-static {v0}, LPR;->e(I)Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    :goto_0
    move-object v5, v0

    .line 29
    goto :goto_1

    .line 30
    :cond_0
    const/4 v0, 0x0

    .line 31
    goto :goto_0

    .line 32
    :goto_1
    invoke-virtual {v7}, Lcom/mxtech/videoplayer/list/MediaListFragment;->t2()V

    .line 33
    .line 34
    .line 35
    and-int/lit8 v13, v11, 0x1

    .line 36
    .line 37
    iget-object v14, v7, Lcom/mxtech/videoplayer/list/MediaListFragment;->U:Ljava/util/ArrayList;

    .line 38
    .line 39
    if-eqz v13, :cond_2

    .line 40
    .line 41
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    .line 42
    .line 43
    .line 44
    move-result v0

    .line 45
    if-ge v0, v1, :cond_1

    .line 46
    .line 47
    goto :goto_2

    .line 48
    :cond_1
    iget-object v6, v7, Lcom/mxtech/videoplayer/list/MediaListFragment;->T:Ljava/util/HashMap;

    .line 49
    .line 50
    new-instance v7, Lcom/mxtech/videoplayer/list/MediaListFragment$l;

    .line 51
    .line 52
    iget-object v2, v10, LhA;->F:Lcom/mxtech/media/directory/MediaFile;

    .line 53
    .line 54
    move-object v0, v7

    .line 55
    move/from16 v1, p1

    .line 56
    .line 57
    move-object v3, v4

    .line 58
    move-object v4, v5

    .line 59
    move-object/from16 v5, p2

    .line 60
    .line 61
    invoke-direct/range {v0 .. v5}, Lcom/mxtech/videoplayer/list/MediaListFragment$l;-><init>(ILcom/mxtech/media/directory/MediaFile;Lcom/mxtech/media/directory/MediaFile;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    .line 62
    .line 63
    .line 64
    invoke-virtual {v6, v10, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 65
    .line 66
    .line 67
    goto/16 :goto_7

    .line 68
    .line 69
    :cond_2
    :goto_2
    iget-object v0, v7, Lcom/mxtech/videoplayer/list/MediaListFragment;->k:LPR;

    .line 70
    .line 71
    iget-object v15, v0, LPR;->r:LFX;

    .line 72
    .line 73
    sget v0, LV90;->g:I

    .line 74
    .line 75
    const/4 v2, 0x0

    .line 76
    if-ne v0, v1, :cond_3

    .line 77
    .line 78
    const/4 v0, 0x1

    .line 79
    goto :goto_3

    .line 80
    :cond_3
    const/4 v0, 0x0

    .line 81
    :goto_3
    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 82
    .line 83
    .line 84
    new-instance v9, LFX$f;

    .line 85
    .line 86
    if-eqz v0, :cond_4

    .line 87
    .line 88
    goto :goto_4

    .line 89
    :cond_4
    const/4 v1, 0x0

    .line 90
    :goto_4
    or-int/lit8 v16, v1, 0x1

    .line 91
    .line 92
    iget-object v3, v10, LhA;->F:Lcom/mxtech/media/directory/MediaFile;

    .line 93
    .line 94
    move-object v0, v9

    .line 95
    move-object v1, v15

    .line 96
    move/from16 v2, p1

    .line 97
    .line 98
    move-object/from16 v6, p2

    .line 99
    .line 100
    move-object/from16 v8, p0

    .line 101
    .line 102
    move-object v12, v9

    .line 103
    move/from16 v9, v16

    .line 104
    .line 105
    invoke-direct/range {v0 .. v9}, LFX$f;-><init>(LFX;ILcom/mxtech/media/directory/MediaFile;Lcom/mxtech/media/directory/MediaFile;Ljava/lang/String;Landroid/graphics/Bitmap;LFX$g;Ljava/lang/Object;I)V

    .line 106
    .line 107
    .line 108
    if-nez v13, :cond_5

    .line 109
    .line 110
    invoke-virtual {v15, v12}, LFX;->e(LFX$f;)V

    .line 111
    .line 112
    .line 113
    goto :goto_5

    .line 114
    :cond_5
    invoke-virtual {v15, v12}, LFX;->d(LFX$f;)V

    .line 115
    .line 116
    .line 117
    :goto_5
    invoke-virtual {v14, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 118
    .line 119
    .line 120
    goto :goto_7

    .line 121
    :cond_6
    iget-object v3, v10, LhA;->P:Lcom/mxtech/media/directory/MediaFile;

    .line 122
    .line 123
    if-nez p3, :cond_7

    .line 124
    .line 125
    invoke-virtual {v7}, Lcom/mxtech/videoplayer/list/MediaListFragment;->t2()V

    .line 126
    .line 127
    .line 128
    :cond_7
    and-int/lit8 v0, v11, 0x1

    .line 129
    .line 130
    iget-object v8, v7, Lcom/mxtech/videoplayer/list/MediaListFragment;->U:Ljava/util/ArrayList;

    .line 131
    .line 132
    if-eqz v0, :cond_9

    .line 133
    .line 134
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    .line 135
    .line 136
    .line 137
    move-result v0

    .line 138
    if-ge v0, v1, :cond_8

    .line 139
    .line 140
    goto :goto_6

    .line 141
    :cond_8
    iget-object v0, v7, Lcom/mxtech/videoplayer/list/MediaListFragment;->T:Ljava/util/HashMap;

    .line 142
    .line 143
    new-instance v1, Lcom/mxtech/videoplayer/list/MediaListFragment$k;

    .line 144
    .line 145
    iget-object v2, v10, LhA;->F:Lcom/mxtech/media/directory/MediaFile;

    .line 146
    .line 147
    invoke-direct {v1, v11, v2, v3}, Lcom/mxtech/videoplayer/list/MediaListFragment$k;-><init>(ILcom/mxtech/media/directory/MediaFile;Lcom/mxtech/media/directory/MediaFile;)V

    .line 148
    .line 149
    .line 150
    invoke-virtual {v0, v10, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 151
    .line 152
    .line 153
    goto :goto_7

    .line 154
    :cond_9
    :goto_6
    iget-object v0, v7, Lcom/mxtech/videoplayer/list/MediaListFragment;->k:LPR;

    .line 155
    .line 156
    iget-object v0, v0, LPR;->r:LFX;

    .line 157
    .line 158
    const/4 v6, 0x0

    .line 159
    iget-object v2, v10, LhA;->F:Lcom/mxtech/media/directory/MediaFile;

    .line 160
    .line 161
    move/from16 v1, p1

    .line 162
    .line 163
    move-object v4, v7

    .line 164
    move-object/from16 v5, p0

    .line 165
    .line 166
    invoke-virtual/range {v0 .. v6}, LFX;->g(ILcom/mxtech/media/directory/MediaFile;Lcom/mxtech/media/directory/MediaFile;LFX$g;Ljava/lang/Object;I)V

    .line 167
    .line 168
    .line 169
    invoke-virtual {v8, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 170
    .line 171
    .line 172
    :goto_7
    iget v0, v10, LhA;->M:I

    .line 173
    .line 174
    or-int/2addr v0, v11

    .line 175
    iput v0, v10, LhA;->M:I

    .line 176
    .line 177
    iget v0, v10, LhA;->N:I

    .line 178
    .line 179
    const/4 v1, 0x1

    .line 180
    add-int/2addr v0, v1

    .line 181
    iput v0, v10, LhA;->N:I

    .line 182
    .line 183
    return-void
.end method

.method public final f()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, LhA;->F:Lcom/mxtech/media/directory/MediaFile;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/mxtech/media/directory/MediaFile;->i()Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    return-object v0

    .line 10
    :cond_0
    const-string v0, ""

    .line 11
    .line 12
    return-object v0
.end method

.method public final g()Ljava/lang/String;
    .locals 2

    .line 1
    sget v0, LV90;->e:I

    .line 2
    .line 3
    and-int/lit8 v0, v0, 0x10

    .line 4
    .line 5
    iget-object v1, p0, LhA;->F:Lcom/mxtech/media/directory/MediaFile;

    .line 6
    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    invoke-virtual {v1}, Lcom/mxtech/media/directory/MediaFile;->h()Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    goto :goto_0

    .line 14
    :cond_0
    invoke-virtual {v1}, Lcom/mxtech/media/directory/MediaFile;->j()Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    :goto_0
    iget-object v1, p0, LLw;->e:Lcom/mxtech/videoplayer/list/MediaListFragment;

    .line 19
    .line 20
    iget-object v1, v1, Lcom/mxtech/videoplayer/list/MediaListFragment;->k:LPR;

    .line 21
    .line 22
    iget-object v1, v1, LPR;->q:Ljava/lang/StringBuilder;

    .line 23
    .line 24
    invoke-static {v0, v1}, Lh10;->b(Ljava/lang/String;Ljava/lang/StringBuilder;)Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    return-object v0
.end method

.method public final i()J
    .locals 2

    .line 1
    iget-object v0, p0, LhA;->F:Lcom/mxtech/media/directory/MediaFile;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/mxtech/media/directory/MediaFile;->f()J

    .line 4
    .line 5
    .line 6
    move-result-wide v0

    .line 7
    return-wide v0
.end method

.method public final k()J
    .locals 2

    .line 1
    iget-object v0, p0, LhA;->F:Lcom/mxtech/media/directory/MediaFile;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/mxtech/media/directory/MediaFile;->e()J

    .line 4
    .line 5
    .line 6
    move-result-wide v0

    .line 7
    return-wide v0
.end method

.method public final l()Lcom/mxtech/media/directory/MediaFile;
    .locals 1

    .line 1
    iget-object v0, p0, LhA;->F:Lcom/mxtech/media/directory/MediaFile;

    .line 2
    .line 3
    return-object v0
.end method

.method public final m()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, LhA;->F:Lcom/mxtech/media/directory/MediaFile;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/mxtech/media/directory/MediaFile;->a()Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    return-object v0
.end method

.method public final m1(LFX;LFX$f;)V
    .locals 6

    .line 1
    iget p1, p0, LhA;->N:I

    .line 2
    .line 3
    const/4 v0, 0x1

    .line 4
    if-lez p1, :cond_0

    .line 5
    .line 6
    sub-int/2addr p1, v0

    .line 7
    iput p1, p0, LhA;->N:I

    .line 8
    .line 9
    :cond_0
    iget p1, p0, LhA;->M:I

    .line 10
    .line 11
    iget v1, p2, LFX$h;->e:I

    .line 12
    .line 13
    not-int v1, v1

    .line 14
    and-int/2addr p1, v1

    .line 15
    iput p1, p0, LhA;->M:I

    .line 16
    .line 17
    iget p1, p2, LFX$h;->k:I

    .line 18
    .line 19
    and-int/2addr p1, v0

    .line 20
    if-eqz p1, :cond_3

    .line 21
    .line 22
    iput-boolean v0, p0, LhA;->G:Z

    .line 23
    .line 24
    iget-byte p1, p2, LFX$h;->p:B

    .line 25
    .line 26
    iput-byte p1, p0, LhA;->H:B

    .line 27
    .line 28
    iget-byte p1, p2, LFX$h;->q:B

    .line 29
    .line 30
    iput-byte p1, p0, LhA;->I:B

    .line 31
    .line 32
    iget-byte p1, p2, LFX$h;->r:B

    .line 33
    .line 34
    iput-byte p1, p0, LhA;->J:B

    .line 35
    .line 36
    iget p1, p2, LFX$h;->t:I

    .line 37
    .line 38
    iput p1, p0, LhA;->K:I

    .line 39
    .line 40
    iget p1, p2, LFX$h;->n:I

    .line 41
    .line 42
    iput p1, p0, LCc0;->y:I

    .line 43
    .line 44
    iget v1, p2, LFX$h;->x:I

    .line 45
    .line 46
    iput v1, p0, LCc0;->z:I

    .line 47
    .line 48
    iget v1, p2, LFX$h;->y:I

    .line 49
    .line 50
    iput v1, p0, LCc0;->A:I

    .line 51
    .line 52
    iget v2, p2, LFX$h;->z:I

    .line 53
    .line 54
    iput v2, p0, LCc0;->B:I

    .line 55
    .line 56
    iget-object v3, p2, LFX$h;->A:Ljava/lang/Boolean;

    .line 57
    .line 58
    iput-object v3, p0, LCc0;->C:Ljava/lang/Boolean;

    .line 59
    .line 60
    sget-object v3, LV90;->b:[I

    .line 61
    .line 62
    array-length v4, v3

    .line 63
    if-lez v4, :cond_3

    .line 64
    .line 65
    const/4 v4, 0x0

    .line 66
    aget v3, v3, v4

    .line 67
    .line 68
    const/16 v4, -0x40

    .line 69
    .line 70
    iget-object v5, p0, LLw;->e:Lcom/mxtech/videoplayer/list/MediaListFragment;

    .line 71
    .line 72
    if-eq v3, v4, :cond_2

    .line 73
    .line 74
    const/16 v4, -0x20

    .line 75
    .line 76
    if-eq v3, v4, :cond_1

    .line 77
    .line 78
    const/16 v4, -0x10

    .line 79
    .line 80
    if-eq v3, v4, :cond_1

    .line 81
    .line 82
    const/16 v4, 0x10

    .line 83
    .line 84
    if-eq v3, v4, :cond_1

    .line 85
    .line 86
    const/16 v4, 0x20

    .line 87
    .line 88
    if-eq v3, v4, :cond_1

    .line 89
    .line 90
    const/16 v1, 0x40

    .line 91
    .line 92
    if-eq v3, v1, :cond_2

    .line 93
    .line 94
    goto :goto_0

    .line 95
    :cond_1
    if-lez v1, :cond_3

    .line 96
    .line 97
    if-lez v2, :cond_3

    .line 98
    .line 99
    invoke-virtual {v5, v0}, Lcom/mxtech/videoplayer/list/MediaListFragment;->l2(Z)V

    .line 100
    .line 101
    .line 102
    goto :goto_0

    .line 103
    :cond_2
    if-lez p1, :cond_3

    .line 104
    .line 105
    invoke-virtual {v5, v0}, Lcom/mxtech/videoplayer/list/MediaListFragment;->l2(Z)V

    .line 106
    .line 107
    .line 108
    :cond_3
    :goto_0
    iget-boolean p1, p2, LFX$h;->B:Z

    .line 109
    .line 110
    if-eqz p1, :cond_4

    .line 111
    .line 112
    iput-boolean v0, p0, LhA;->O:Z

    .line 113
    .line 114
    :cond_4
    invoke-virtual {p0}, LhA;->K()V

    .line 115
    .line 116
    .line 117
    return-void
.end method

.method public final n()I
    .locals 1

    .line 1
    const/4 v0, 0x2

    .line 2
    return v0
.end method

.method public final o(I)Ljava/util/Collection;
    .locals 6

    .line 1
    new-instance v0, Ljava/util/LinkedList;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    .line 4
    .line 5
    .line 6
    and-int/lit8 v1, p1, 0x2

    .line 7
    .line 8
    if-eqz v1, :cond_0

    .line 9
    .line 10
    iget-object v1, p0, LhA;->P:Lcom/mxtech/media/directory/MediaFile;

    .line 11
    .line 12
    if-eqz v1, :cond_0

    .line 13
    .line 14
    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 15
    .line 16
    .line 17
    :cond_0
    and-int/lit8 p1, p1, 0x1

    .line 18
    .line 19
    if-eqz p1, :cond_2

    .line 20
    .line 21
    iget-object p1, p0, LhA;->L:[Lcom/mxtech/media/directory/MediaFile;

    .line 22
    .line 23
    if-eqz p1, :cond_2

    .line 24
    .line 25
    iget-object p1, p0, LhA;->F:Lcom/mxtech/media/directory/MediaFile;

    .line 26
    .line 27
    invoke-virtual {p1}, Lcom/mxtech/media/directory/MediaFile;->i()Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object p1

    .line 31
    iget-object v1, p0, LhA;->L:[Lcom/mxtech/media/directory/MediaFile;

    .line 32
    .line 33
    array-length v2, v1

    .line 34
    const/4 v3, 0x0

    .line 35
    :goto_0
    if-ge v3, v2, :cond_2

    .line 36
    .line 37
    aget-object v4, v1, v3

    .line 38
    .line 39
    iget-object v5, v4, Lcom/mxtech/media/directory/MediaFile;->d:Ljava/lang/String;

    .line 40
    .line 41
    invoke-static {v5, p1}, Lcom/mxtech/io/Files;->t(Ljava/lang/String;Ljava/lang/String;)Z

    .line 42
    .line 43
    .line 44
    move-result v5

    .line 45
    if-eqz v5, :cond_1

    .line 46
    .line 47
    invoke-virtual {v0, v4}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 48
    .line 49
    .line 50
    :cond_1
    add-int/lit8 v3, v3, 0x1

    .line 51
    .line 52
    goto :goto_0

    .line 53
    :cond_2
    return-object v0
.end method

.method public final p(JJ)I
    .locals 6

    .line 1
    iget-wide v0, p0, LLw;->n:J

    .line 2
    .line 3
    cmp-long v2, v0, p1

    .line 4
    .line 5
    if-nez v2, :cond_0

    .line 6
    .line 7
    const/4 p1, 0x1

    .line 8
    goto :goto_0

    .line 9
    :cond_0
    const/4 p1, 0x0

    .line 10
    :goto_0
    iget-wide v0, p0, LCc0;->E:J

    .line 11
    .line 12
    const-wide/16 v2, 0x0

    .line 13
    .line 14
    cmp-long p2, v0, v2

    .line 15
    .line 16
    if-gez p2, :cond_2

    .line 17
    .line 18
    iget-wide v0, p0, LCc0;->D:J

    .line 19
    .line 20
    cmp-long p2, v0, v2

    .line 21
    .line 22
    if-eqz p2, :cond_1

    .line 23
    .line 24
    goto :goto_1

    .line 25
    :cond_1
    invoke-virtual {p0}, LLw;->j()J

    .line 26
    .line 27
    .line 28
    move-result-wide v0

    .line 29
    :goto_1
    iget-wide v4, p0, LLw;->n:J

    .line 30
    .line 31
    cmp-long p2, v4, v2

    .line 32
    .line 33
    if-gez p2, :cond_3

    .line 34
    .line 35
    sget-wide v2, LV90;->n:J

    .line 36
    .line 37
    add-long/2addr v0, v2

    .line 38
    cmp-long p2, p3, v0

    .line 39
    .line 40
    if-gez p2, :cond_3

    .line 41
    .line 42
    or-int/lit8 p1, p1, 0x2

    .line 43
    .line 44
    goto :goto_2

    .line 45
    :cond_2
    or-int/lit8 p1, p1, 0x4

    .line 46
    .line 47
    :cond_3
    :goto_2
    return p1
.end method

.method public final r()[Lcom/mxtech/media/directory/MediaFile;
    .locals 3

    .line 1
    iget-object v0, p0, LhA;->F:Lcom/mxtech/media/directory/MediaFile;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    new-array v1, v1, [Lcom/mxtech/media/directory/MediaFile;

    .line 5
    .line 6
    const/4 v2, 0x0

    .line 7
    aput-object v0, v1, v2

    .line 8
    .line 9
    return-object v1
.end method

.method public final t()Landroid/net/Uri;
    .locals 1

    .line 1
    iget-object v0, p0, LhA;->P:Lcom/mxtech/media/directory/MediaFile;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {v0}, Lcom/mxtech/media/directory/MediaFile;->k()Landroid/net/Uri;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    return-object v0

    .line 10
    :cond_0
    const/4 v0, 0x0

    .line 11
    return-object v0
.end method

.method public final u()V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    iput v0, p0, LhA;->M:I

    .line 3
    .line 4
    iput v0, p0, LhA;->N:I

    .line 5
    .line 6
    return-void
.end method

.method public final v()V
    .locals 1

    .line 1
    sget-object v0, Lay0;->a:Ljava/lang/String;

    .line 2
    .line 3
    invoke-super {p0}, LCc0;->v()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final x()V
    .locals 3

    .line 1
    const/4 v0, 0x0

    .line 2
    iput-boolean v0, p0, LhA;->O:Z

    .line 3
    .line 4
    iget-object v1, p0, LhA;->P:Lcom/mxtech/media/directory/MediaFile;

    .line 5
    .line 6
    if-eqz v1, :cond_0

    .line 7
    .line 8
    const/4 v1, 0x6

    .line 9
    goto :goto_0

    .line 10
    :cond_0
    const/4 v1, 0x2

    .line 11
    :goto_0
    iget v2, p0, LhA;->M:I

    .line 12
    .line 13
    not-int v2, v2

    .line 14
    and-int/2addr v1, v2

    .line 15
    if-eqz v1, :cond_1

    .line 16
    .line 17
    const/4 v2, 0x0

    .line 18
    invoke-virtual {p0, v1, v2, v0}, LhA;->L(ILandroid/graphics/Bitmap;Z)V

    .line 19
    .line 20
    .line 21
    :cond_1
    return-void
.end method

.method public final y(Ljava/lang/String;)Z
    .locals 11

    .line 1
    iget-object v0, p0, LhA;->F:Lcom/mxtech/media/directory/MediaFile;

    .line 2
    .line 3
    iget-object v1, v0, Lcom/mxtech/media/directory/MediaFile;->d:Ljava/lang/String;

    .line 4
    .line 5
    invoke-static {v1}, Lcom/mxtech/io/Files;->F(Ljava/lang/String;)Lcom/mxtech/io/Files$e;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    iget-object v2, v1, Lcom/mxtech/io/Files$e;->b:Ljava/lang/String;

    .line 10
    .line 11
    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 12
    .line 13
    .line 14
    move-result v2

    .line 15
    const/4 v3, 0x0

    .line 16
    if-nez v2, :cond_6

    .line 17
    .line 18
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    .line 19
    .line 20
    .line 21
    move-result v2

    .line 22
    if-eqz v2, :cond_0

    .line 23
    .line 24
    goto :goto_1

    .line 25
    :cond_0
    iput-object p1, v1, Lcom/mxtech/io/Files$e;->b:Ljava/lang/String;

    .line 26
    .line 27
    invoke-virtual {v1}, Lcom/mxtech/io/Files$e;->a()Ljava/io/File;

    .line 28
    .line 29
    .line 30
    move-result-object p1

    .line 31
    iget-object v1, p0, LLw;->e:Lcom/mxtech/videoplayer/list/MediaListFragment;

    .line 32
    .line 33
    iget-object v1, v1, Lcom/mxtech/videoplayer/list/MediaListFragment;->k:LPR;

    .line 34
    .line 35
    iget-object v1, v1, LPR;->m:Lcom/mxtech/videoplayer/a;

    .line 36
    .line 37
    invoke-virtual {v0}, Lcom/mxtech/media/directory/MediaFile;->b()Ljava/io/File;

    .line 38
    .line 39
    .line 40
    move-result-object v2

    .line 41
    iget-object v4, p0, LhA;->L:[Lcom/mxtech/media/directory/MediaFile;

    .line 42
    .line 43
    const/4 v5, 0x0

    .line 44
    if-eqz v4, :cond_1

    .line 45
    .line 46
    array-length v6, v4

    .line 47
    new-array v6, v6, [Ljava/io/File;

    .line 48
    .line 49
    array-length v7, v4

    .line 50
    const/4 v8, 0x0

    .line 51
    :goto_0
    if-ge v3, v7, :cond_2

    .line 52
    .line 53
    aget-object v9, v4, v3

    .line 54
    .line 55
    add-int/lit8 v10, v8, 0x1

    .line 56
    .line 57
    invoke-virtual {v9}, Lcom/mxtech/media/directory/MediaFile;->b()Ljava/io/File;

    .line 58
    .line 59
    .line 60
    move-result-object v9

    .line 61
    aput-object v9, v6, v8

    .line 62
    .line 63
    add-int/lit8 v3, v3, 0x1

    .line 64
    .line 65
    move v8, v10

    .line 66
    goto :goto_0

    .line 67
    :cond_1
    move-object v6, v5

    .line 68
    :cond_2
    iget-object v3, p0, LhA;->P:Lcom/mxtech/media/directory/MediaFile;

    .line 69
    .line 70
    if-eqz v3, :cond_3

    .line 71
    .line 72
    invoke-virtual {v3}, Lcom/mxtech/media/directory/MediaFile;->b()Ljava/io/File;

    .line 73
    .line 74
    .line 75
    move-result-object v5

    .line 76
    :cond_3
    invoke-static {v1, v2, p1, v6, v5}, Lh10;->l(Lcom/mxtech/videoplayer/d;Ljava/io/File;Ljava/io/File;[Ljava/io/File;Ljava/io/File;)Z

    .line 77
    .line 78
    .line 79
    move-result v1

    .line 80
    if-eqz v1, :cond_5

    .line 81
    .line 82
    sget-object v2, Lm50;->k:Lm50;

    .line 83
    .line 84
    const-class v3, Lkj0;

    .line 85
    .line 86
    invoke-virtual {v2, v3}, Lm50;->a(Ljava/lang/Class;)Ljava/lang/Object;

    .line 87
    .line 88
    .line 89
    move-result-object v2

    .line 90
    check-cast v2, Lkj0;

    .line 91
    .line 92
    if-eqz v2, :cond_4

    .line 93
    .line 94
    invoke-virtual {v0}, Lcom/mxtech/media/directory/MediaFile;->b()Ljava/io/File;

    .line 95
    .line 96
    .line 97
    invoke-interface {v2}, Lkj0;->d()V

    .line 98
    .line 99
    .line 100
    :cond_4
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    .line 101
    .line 102
    .line 103
    move-result-object p1

    .line 104
    iget-object v0, v0, Lcom/mxtech/media/directory/MediaFile;->d:Ljava/lang/String;

    .line 105
    .line 106
    invoke-static {p1, v0}, LUC0;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 107
    .line 108
    .line 109
    :cond_5
    return v1

    .line 110
    :cond_6
    :goto_1
    return v3
.end method

.method public final z(Landroid/view/View;)V
    .locals 36

    .line 1
    move-object/from16 v7, p0

    .line 2
    .line 3
    move-object/from16 v0, p1

    .line 4
    .line 5
    sget v1, LV90;->e:I

    .line 6
    .line 7
    const/4 v9, 0x1

    .line 8
    and-int/2addr v1, v9

    .line 9
    if-eqz v1, :cond_2

    .line 10
    .line 11
    sget-object v1, Lcom/mxtech/videoplayer/L;->r:LAw0;

    .line 12
    .line 13
    iget-object v2, v7, LLw;->k:Landroid/net/Uri;

    .line 14
    .line 15
    iget-object v3, v7, LhA;->P:Lcom/mxtech/media/directory/MediaFile;

    .line 16
    .line 17
    invoke-virtual {v1, v2, v3}, LAw0;->b(Landroid/net/Uri;Lcom/mxtech/media/directory/MediaFile;)LBw0;

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    if-eqz v1, :cond_1

    .line 22
    .line 23
    iget-boolean v2, v1, LBw0;->a:Z

    .line 24
    .line 25
    if-nez v2, :cond_0

    .line 26
    .line 27
    goto :goto_0

    .line 28
    :cond_0
    const/4 v2, 0x0

    .line 29
    goto :goto_1

    .line 30
    :cond_1
    :goto_0
    const/4 v2, 0x1

    .line 31
    :goto_1
    move-object v12, v1

    .line 32
    move v13, v2

    .line 33
    goto :goto_2

    .line 34
    :cond_2
    const/4 v12, 0x0

    .line 35
    const/4 v13, 0x0

    .line 36
    :goto_2
    new-instance v14, Landroid/text/SpannableStringBuilder;

    .line 37
    .line 38
    invoke-virtual/range {p0 .. p0}, LLw;->F()Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object v1

    .line 42
    invoke-direct {v14, v1}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 43
    .line 44
    .line 45
    new-instance v15, Ljava/lang/StringBuilder;

    .line 46
    .line 47
    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    .line 48
    .line 49
    .line 50
    const v1, 0x7f0a037c

    .line 51
    .line 52
    .line 53
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 54
    .line 55
    .line 56
    move-result-object v1

    .line 57
    move-object v6, v1

    .line 58
    check-cast v6, Landroid/widget/ImageView;

    .line 59
    .line 60
    const v1, 0x7f0a081b

    .line 61
    .line 62
    .line 63
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 64
    .line 65
    .line 66
    move-result-object v1

    .line 67
    move-object v5, v1

    .line 68
    check-cast v5, Landroid/widget/ImageView;

    .line 69
    .line 70
    const v1, 0x7f0a082e

    .line 71
    .line 72
    .line 73
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 74
    .line 75
    .line 76
    move-result-object v1

    .line 77
    move-object v4, v1

    .line 78
    check-cast v4, Landroid/widget/TextView;

    .line 79
    .line 80
    const v1, 0x7f0a03ec

    .line 81
    .line 82
    .line 83
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 84
    .line 85
    .line 86
    move-result-object v1

    .line 87
    move-object v3, v1

    .line 88
    check-cast v3, Landroid/widget/ImageView;

    .line 89
    .line 90
    const v1, 0x7f0a0919

    .line 91
    .line 92
    .line 93
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 94
    .line 95
    .line 96
    move-result-object v1

    .line 97
    move-object v2, v1

    .line 98
    check-cast v2, Landroid/widget/TextView;

    .line 99
    .line 100
    const v1, 0x7f0a03b0

    .line 101
    .line 102
    .line 103
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 104
    .line 105
    .line 106
    move-result-object v1

    .line 107
    check-cast v1, Landroid/widget/TextView;

    .line 108
    .line 109
    const v11, 0x7f0a058b

    .line 110
    .line 111
    .line 112
    invoke-virtual {v0, v11}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 113
    .line 114
    .line 115
    move-result-object v11

    .line 116
    check-cast v11, Landroid/widget/TextView;

    .line 117
    .line 118
    const v9, 0x7f0a0303

    .line 119
    .line 120
    .line 121
    invoke-virtual {v0, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 122
    .line 123
    .line 124
    move-result-object v9

    .line 125
    check-cast v9, Lcom/google/android/flexbox/FlexboxLayout;

    .line 126
    .line 127
    const v10, 0x7f0a0420

    .line 128
    .line 129
    .line 130
    invoke-virtual {v0, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 131
    .line 132
    .line 133
    move-result-object v10

    .line 134
    check-cast v10, Landroid/widget/ImageView;

    .line 135
    .line 136
    const v8, 0x7f0a0479

    .line 137
    .line 138
    .line 139
    invoke-virtual {v0, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 140
    .line 141
    .line 142
    move-result-object v8

    .line 143
    check-cast v8, Lcom/mxtech/videoplayer/list/MediaListItemLayout;

    .line 144
    .line 145
    move-object/from16 v17, v1

    .line 146
    .line 147
    const v1, 0x7f0a05c3

    .line 148
    .line 149
    .line 150
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 151
    .line 152
    .line 153
    move-result-object v1

    .line 154
    move-object/from16 v18, v1

    .line 155
    .line 156
    check-cast v18, Lcom/mxtech/videoplayer/widget/CheckableConstraintLayout;

    .line 157
    .line 158
    const v1, 0x7f0a0160

    .line 159
    .line 160
    .line 161
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 162
    .line 163
    .line 164
    move-result-object v1

    .line 165
    check-cast v1, Landroidx/cardview/widget/CardView;

    .line 166
    .line 167
    move-object/from16 v19, v1

    .line 168
    .line 169
    const v1, 0x7f0a0384

    .line 170
    .line 171
    .line 172
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 173
    .line 174
    .line 175
    move-result-object v20

    .line 176
    const v1, 0x7f0a027e

    .line 177
    .line 178
    .line 179
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 180
    .line 181
    .line 182
    move-result-object v1

    .line 183
    check-cast v1, Landroid/widget/TextView;

    .line 184
    .line 185
    move-object/from16 v21, v1

    .line 186
    .line 187
    const v1, 0x7f0a077a

    .line 188
    .line 189
    .line 190
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 191
    .line 192
    .line 193
    move-result-object v1

    .line 194
    check-cast v1, Landroid/widget/TextView;

    .line 195
    .line 196
    sget-boolean v22, Lvs;->g:Z

    .line 197
    .line 198
    move/from16 v23, v13

    .line 199
    .line 200
    const/16 v13, 0x8

    .line 201
    .line 202
    if-eqz v22, :cond_3

    .line 203
    .line 204
    move-object/from16 v22, v1

    .line 205
    .line 206
    const v1, 0x7f0a0509

    .line 207
    .line 208
    .line 209
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    .line 210
    .line 211
    .line 212
    move-result-object v0

    .line 213
    invoke-virtual {v0, v13}, Landroid/view/View;->setVisibility(I)V

    .line 214
    .line 215
    .line 216
    goto :goto_3

    .line 217
    :cond_3
    move-object/from16 v22, v1

    .line 218
    .line 219
    :goto_3
    new-instance v1, LeA;

    .line 220
    .line 221
    move-object v0, v1

    .line 222
    move-object v13, v1

    .line 223
    move-object/from16 v24, v17

    .line 224
    .line 225
    move-object/from16 v25, v19

    .line 226
    .line 227
    move-object/from16 v26, v21

    .line 228
    .line 229
    move-object/from16 v27, v22

    .line 230
    .line 231
    move-object/from16 v1, p0

    .line 232
    .line 233
    move-object/from16 v28, v2

    .line 234
    .line 235
    move-object/from16 v2, v18

    .line 236
    .line 237
    move-object/from16 v29, v3

    .line 238
    .line 239
    move-object v3, v10

    .line 240
    move-object v10, v4

    .line 241
    move-object v4, v6

    .line 242
    move-object/from16 p1, v5

    .line 243
    .line 244
    move-object/from16 v5, v20

    .line 245
    .line 246
    move-object/from16 v18, v15

    .line 247
    .line 248
    move-object v15, v6

    .line 249
    move-object/from16 v6, p1

    .line 250
    .line 251
    invoke-direct/range {v0 .. v6}, LeA;-><init>(LhA;Lcom/mxtech/videoplayer/widget/CheckableConstraintLayout;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/view/View;Landroid/widget/ImageView;)V

    .line 252
    .line 253
    .line 254
    invoke-virtual {v8, v13}, Lcom/mxtech/widget/CheckableRelativeLayout;->setOnViewCheckedListener(Lcom/mxtech/widget/CheckableRelativeLayout$a;)V

    .line 255
    .line 256
    .line 257
    iget v0, v7, LLw;->p:I

    .line 258
    .line 259
    const/4 v1, 0x2

    .line 260
    and-int/2addr v0, v1

    .line 261
    if-eqz v0, :cond_4

    .line 262
    .line 263
    const/4 v0, 0x0

    .line 264
    invoke-virtual {v11, v0}, Landroid/view/View;->setVisibility(I)V

    .line 265
    .line 266
    .line 267
    goto :goto_4

    .line 268
    :cond_4
    const/16 v0, 0x8

    .line 269
    .line 270
    invoke-virtual {v11, v0}, Landroid/view/View;->setVisibility(I)V

    .line 271
    .line 272
    .line 273
    :goto_4
    sget v0, LV90;->e:I

    .line 274
    .line 275
    const/4 v1, 0x1

    .line 276
    and-int/2addr v0, v1

    .line 277
    iget-object v1, v7, LLw;->e:Lcom/mxtech/videoplayer/list/MediaListFragment;

    .line 278
    .line 279
    if-eqz v0, :cond_8

    .line 280
    .line 281
    if-nez v12, :cond_7

    .line 282
    .line 283
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    .line 284
    .line 285
    .line 286
    move-result-object v0

    .line 287
    check-cast v0, Landroid/graphics/drawable/Drawable;

    .line 288
    .line 289
    if-nez v0, :cond_6

    .line 290
    .line 291
    new-instance v0, LBw0;

    .line 292
    .line 293
    iget-object v2, v1, Lcom/mxtech/videoplayer/list/MediaListFragment;->k:LPR;

    .line 294
    .line 295
    iget-object v3, v2, LPR;->n:LuV;

    .line 296
    .line 297
    iget-object v4, v2, LPR;->t:Landroid/graphics/Bitmap;

    .line 298
    .line 299
    if-nez v4, :cond_5

    .line 300
    .line 301
    iget-object v4, v2, LPR;->s:LDw0;

    .line 302
    .line 303
    const/4 v5, 0x0

    .line 304
    invoke-virtual {v4, v5}, LDw0;->a(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    .line 305
    .line 306
    .line 307
    move-result-object v4

    .line 308
    iput-object v4, v2, LPR;->t:Landroid/graphics/Bitmap;

    .line 309
    .line 310
    goto :goto_5

    .line 311
    :cond_5
    const/4 v5, 0x0

    .line 312
    :goto_5
    iget-object v2, v2, LPR;->t:Landroid/graphics/Bitmap;

    .line 313
    .line 314
    const/16 v33, 0x0

    .line 315
    .line 316
    const/16 v34, 0x0

    .line 317
    .line 318
    const/16 v35, 0x0

    .line 319
    .line 320
    move-object/from16 v30, v0

    .line 321
    .line 322
    move-object/from16 v31, v3

    .line 323
    .line 324
    move-object/from16 v32, v2

    .line 325
    .line 326
    invoke-direct/range {v30 .. v35}, LBw0;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;ZZ)V

    .line 327
    .line 328
    .line 329
    move-object/from16 v2, p1

    .line 330
    .line 331
    invoke-virtual {v2, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 332
    .line 333
    .line 334
    goto :goto_6

    .line 335
    :cond_6
    move-object/from16 v2, p1

    .line 336
    .line 337
    const/4 v5, 0x0

    .line 338
    goto :goto_6

    .line 339
    :cond_7
    move-object/from16 v2, p1

    .line 340
    .line 341
    const/4 v5, 0x0

    .line 342
    move-object v0, v12

    .line 343
    :goto_6
    invoke-virtual {v2, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 344
    .line 345
    .line 346
    const/4 v0, 0x0

    .line 347
    invoke-virtual {v2, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 348
    .line 349
    .line 350
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    .line 351
    .line 352
    .line 353
    move-result-object v0

    .line 354
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    .line 355
    .line 356
    .line 357
    move-result-object v0

    .line 358
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 359
    .line 360
    const/high16 v2, 0x40000000    # 2.0f

    .line 361
    .line 362
    mul-float v2, v2, v0

    .line 363
    .line 364
    move-object/from16 v0, v25

    .line 365
    .line 366
    invoke-virtual {v0, v2}, Landroidx/cardview/widget/CardView;->setCardElevation(F)V

    .line 367
    .line 368
    .line 369
    const/16 v3, 0x8

    .line 370
    .line 371
    invoke-virtual {v15, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 372
    .line 373
    .line 374
    goto :goto_9

    .line 375
    :cond_8
    move-object/from16 v2, p1

    .line 376
    .line 377
    move-object/from16 v0, v25

    .line 378
    .line 379
    const/16 v3, 0x8

    .line 380
    .line 381
    const/4 v5, 0x0

    .line 382
    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 383
    .line 384
    .line 385
    const/4 v2, 0x0

    .line 386
    invoke-virtual {v0, v2}, Landroidx/cardview/widget/CardView;->setCardElevation(F)V

    .line 387
    .line 388
    .line 389
    iget-object v0, v1, Lcom/mxtech/videoplayer/list/MediaListFragment;->k:LPR;

    .line 390
    .line 391
    iget-byte v2, v7, LhA;->H:B

    .line 392
    .line 393
    iget-byte v3, v7, LhA;->I:B

    .line 394
    .line 395
    iget-object v4, v0, LPR;->n:LuV;

    .line 396
    .line 397
    if-lez v2, :cond_a

    .line 398
    .line 399
    iget-object v2, v0, LPR;->u:Landroid/graphics/Bitmap;

    .line 400
    .line 401
    if-nez v2, :cond_9

    .line 402
    .line 403
    const v2, 0x7f080608

    .line 404
    .line 405
    .line 406
    invoke-static {v4, v2}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    .line 407
    .line 408
    .line 409
    move-result-object v2

    .line 410
    iput-object v2, v0, LPR;->u:Landroid/graphics/Bitmap;

    .line 411
    .line 412
    :cond_9
    iget-object v0, v0, LPR;->u:Landroid/graphics/Bitmap;

    .line 413
    .line 414
    invoke-virtual {v15, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 415
    .line 416
    .line 417
    :goto_7
    const/4 v0, 0x0

    .line 418
    goto :goto_8

    .line 419
    :cond_a
    if-lez v3, :cond_c

    .line 420
    .line 421
    iget-object v2, v0, LPR;->v:Landroid/graphics/Bitmap;

    .line 422
    .line 423
    if-nez v2, :cond_b

    .line 424
    .line 425
    const v2, 0x7f080607

    .line 426
    .line 427
    .line 428
    invoke-static {v4, v2}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    .line 429
    .line 430
    .line 431
    move-result-object v2

    .line 432
    iput-object v2, v0, LPR;->v:Landroid/graphics/Bitmap;

    .line 433
    .line 434
    :cond_b
    iget-object v0, v0, LPR;->v:Landroid/graphics/Bitmap;

    .line 435
    .line 436
    invoke-virtual {v15, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 437
    .line 438
    .line 439
    goto :goto_7

    .line 440
    :cond_c
    iget-object v2, v0, LPR;->w:Landroid/graphics/Bitmap;

    .line 441
    .line 442
    if-nez v2, :cond_d

    .line 443
    .line 444
    const v2, 0x7f080609

    .line 445
    .line 446
    .line 447
    invoke-static {v4, v2}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    .line 448
    .line 449
    .line 450
    move-result-object v2

    .line 451
    iput-object v2, v0, LPR;->w:Landroid/graphics/Bitmap;

    .line 452
    .line 453
    :cond_d
    iget-object v0, v0, LPR;->w:Landroid/graphics/Bitmap;

    .line 454
    .line 455
    invoke-virtual {v15, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 456
    .line 457
    .line 458
    goto :goto_7

    .line 459
    :goto_8
    invoke-virtual {v15, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 460
    .line 461
    .line 462
    :goto_9
    iget-object v0, v1, Lcom/mxtech/videoplayer/list/MediaListFragment;->k:LPR;

    .line 463
    .line 464
    iget v2, v7, LLw;->p:I

    .line 465
    .line 466
    const/4 v3, 0x1

    .line 467
    and-int/lit8 v4, v2, 0x1

    .line 468
    .line 469
    if-eqz v4, :cond_e

    .line 470
    .line 471
    sget v2, LV90;->j:I

    .line 472
    .line 473
    iget-object v0, v0, LPR;->c:Landroid/content/res/ColorStateList;

    .line 474
    .line 475
    goto :goto_b

    .line 476
    :cond_e
    and-int/lit8 v2, v2, 0x4

    .line 477
    .line 478
    if-eqz v2, :cond_f

    .line 479
    .line 480
    iget-object v0, v0, LPR;->b:Landroid/content/res/ColorStateList;

    .line 481
    .line 482
    :goto_a
    const/4 v2, 0x0

    .line 483
    goto :goto_b

    .line 484
    :cond_f
    iget-object v0, v0, LPR;->a:Landroid/content/res/ColorStateList;

    .line 485
    .line 486
    goto :goto_a

    .line 487
    :goto_b
    invoke-virtual {v10, v0}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 488
    .line 489
    .line 490
    invoke-virtual {v10}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    .line 491
    .line 492
    .line 493
    move-result-object v0

    .line 494
    invoke-virtual {v10, v0, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 495
    .line 496
    .line 497
    invoke-virtual {v10, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 498
    .line 499
    .line 500
    iget-object v0, v1, Lcom/mxtech/videoplayer/list/MediaListFragment;->A:Lcom/mxtech/videoplayer/list/a;

    .line 501
    .line 502
    iget-boolean v0, v0, Lcom/mxtech/videoplayer/list/a;->i:Z

    .line 503
    .line 504
    sget-object v2, LhA;->R:[Ljava/lang/String;

    .line 505
    .line 506
    sget-object v3, LhA;->T:[Ljava/lang/String;

    .line 507
    .line 508
    sget-object v4, LhA;->S:[I

    .line 509
    .line 510
    const-string v6, "CAP"

    .line 511
    .line 512
    const/16 v8, 0x18

    .line 513
    .line 514
    if-nez v0, :cond_3d

    .line 515
    .line 516
    if-eqz v9, :cond_10

    .line 517
    .line 518
    invoke-virtual {v9}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 519
    .line 520
    .line 521
    goto :goto_c

    .line 522
    :cond_10
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 523
    .line 524
    const-string v10, "view shouldn\'t be null file."

    .line 525
    .line 526
    invoke-direct {v0, v10}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 527
    .line 528
    .line 529
    invoke-static {v0}, Lfy0;->c(Ljava/lang/Throwable;)V

    .line 530
    .line 531
    .line 532
    :goto_c
    iget-byte v0, v7, LhA;->J:B

    .line 533
    .line 534
    if-lez v0, :cond_13

    .line 535
    .line 536
    const/4 v0, 0x0

    .line 537
    const/4 v10, 0x0

    .line 538
    :goto_d
    const/16 v11, 0x32

    .line 539
    .line 540
    if-ge v10, v8, :cond_12

    .line 541
    .line 542
    iget v13, v7, LhA;->K:I

    .line 543
    .line 544
    const/4 v14, 0x1

    .line 545
    shl-int v15, v14, v10

    .line 546
    .line 547
    and-int/2addr v13, v15

    .line 548
    if-eqz v13, :cond_11

    .line 549
    .line 550
    sget-object v13, Lcom/mxtech/media/FFPlayer;->a0:[Ljava/lang/String;

    .line 551
    .line 552
    aget-object v13, v13, v10

    .line 553
    .line 554
    aget v14, v4, v10

    .line 555
    .line 556
    aget-object v15, v3, v10

    .line 557
    .line 558
    if-eqz v13, :cond_11

    .line 559
    .line 560
    if-ltz v14, :cond_11

    .line 561
    .line 562
    iget-object v0, v1, Lcom/mxtech/videoplayer/list/MediaListFragment;->k:LPR;

    .line 563
    .line 564
    invoke-virtual {v0, v9, v15, v11}, LPR;->a(Lcom/google/android/flexbox/FlexboxLayout;Ljava/lang/String;I)V

    .line 565
    .line 566
    .line 567
    const/4 v0, 0x1

    .line 568
    :cond_11
    const/4 v11, 0x1

    .line 569
    add-int/2addr v10, v11

    .line 570
    goto :goto_d

    .line 571
    :cond_12
    if-nez v0, :cond_13

    .line 572
    .line 573
    iget-object v0, v1, Lcom/mxtech/videoplayer/list/MediaListFragment;->k:LPR;

    .line 574
    .line 575
    invoke-virtual {v0, v9, v6, v11}, LPR;->a(Lcom/google/android/flexbox/FlexboxLayout;Ljava/lang/String;I)V

    .line 576
    .line 577
    .line 578
    :cond_13
    iget-object v0, v7, LhA;->L:[Lcom/mxtech/media/directory/MediaFile;

    .line 579
    .line 580
    if-eqz v0, :cond_15

    .line 581
    .line 582
    array-length v3, v0

    .line 583
    const/4 v4, 0x0

    .line 584
    :goto_e
    if-ge v4, v3, :cond_15

    .line 585
    .line 586
    aget-object v6, v0, v4

    .line 587
    .line 588
    iget-object v6, v6, Lcom/mxtech/media/directory/MediaFile;->d:Ljava/lang/String;

    .line 589
    .line 590
    invoke-static {v6}, Lcu0;->h(Ljava/lang/String;)I

    .line 591
    .line 592
    .line 593
    move-result v6

    .line 594
    if-ltz v6, :cond_14

    .line 595
    .line 596
    iget-object v8, v1, Lcom/mxtech/videoplayer/list/MediaListFragment;->k:LPR;

    .line 597
    .line 598
    aget-object v6, v2, v6

    .line 599
    .line 600
    const/16 v10, 0x33

    .line 601
    .line 602
    invoke-virtual {v8, v9, v6, v10}, LPR;->a(Lcom/google/android/flexbox/FlexboxLayout;Ljava/lang/String;I)V

    .line 603
    .line 604
    .line 605
    :cond_14
    const/4 v6, 0x1

    .line 606
    add-int/2addr v4, v6

    .line 607
    goto :goto_e

    .line 608
    :cond_15
    iget-object v0, v1, Lcom/mxtech/videoplayer/list/MediaListFragment;->k:LPR;

    .line 609
    .line 610
    iget-object v0, v0, LPR;->n:LuV;

    .line 611
    .line 612
    iget-object v0, v0, LuV;->a:Landroid/content/res/Resources;

    .line 613
    .line 614
    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    .line 615
    .line 616
    .line 617
    move-result-object v0

    .line 618
    iget v0, v0, Landroid/content/res/Configuration;->screenWidthDp:I

    .line 619
    .line 620
    const/16 v2, 0x1f4

    .line 621
    .line 622
    if-lt v0, v2, :cond_16

    .line 623
    .line 624
    const/4 v0, 0x1

    .line 625
    goto :goto_f

    .line 626
    :cond_16
    const/4 v0, 0x0

    .line 627
    :goto_f
    sget v2, LV90;->e:I

    .line 628
    .line 629
    const/16 v3, 0x40

    .line 630
    .line 631
    and-int/2addr v2, v3

    .line 632
    if-eqz v2, :cond_17

    .line 633
    .line 634
    invoke-virtual/range {p0 .. p0}, LCc0;->H()Z

    .line 635
    .line 636
    .line 637
    move-result v2

    .line 638
    if-eqz v2, :cond_17

    .line 639
    .line 640
    const/4 v2, 0x1

    .line 641
    goto :goto_10

    .line 642
    :cond_17
    const/4 v2, 0x0

    .line 643
    :goto_10
    sget v4, LV90;->e:I

    .line 644
    .line 645
    and-int/lit16 v6, v4, 0x80

    .line 646
    .line 647
    if-eqz v6, :cond_18

    .line 648
    .line 649
    iget v6, v7, LCc0;->z:I

    .line 650
    .line 651
    if-lez v6, :cond_18

    .line 652
    .line 653
    const/4 v6, 0x1

    .line 654
    goto :goto_11

    .line 655
    :cond_18
    const/4 v6, 0x0

    .line 656
    :goto_11
    and-int/lit8 v8, v4, 0x4

    .line 657
    .line 658
    if-eqz v8, :cond_19

    .line 659
    .line 660
    const/4 v8, 0x1

    .line 661
    :goto_12
    const/4 v10, 0x2

    .line 662
    goto :goto_13

    .line 663
    :cond_19
    const/4 v8, 0x0

    .line 664
    goto :goto_12

    .line 665
    :goto_13
    and-int/2addr v4, v10

    .line 666
    if-eqz v4, :cond_1a

    .line 667
    .line 668
    const/4 v4, 0x1

    .line 669
    goto :goto_14

    .line 670
    :cond_1a
    const/4 v4, 0x0

    .line 671
    :goto_14
    if-eqz v2, :cond_1d

    .line 672
    .line 673
    if-eqz v0, :cond_1b

    .line 674
    .line 675
    iget v10, v7, LCc0;->A:I

    .line 676
    .line 677
    move-object/from16 v11, v18

    .line 678
    .line 679
    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 680
    .line 681
    .line 682
    const-string v10, " x "

    .line 683
    .line 684
    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 685
    .line 686
    .line 687
    iget v10, v7, LCc0;->B:I

    .line 688
    .line 689
    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 690
    .line 691
    .line 692
    goto :goto_15

    .line 693
    :cond_1b
    move-object/from16 v11, v18

    .line 694
    .line 695
    iget v10, v7, LCc0;->B:I

    .line 696
    .line 697
    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 698
    .line 699
    .line 700
    :goto_15
    iget-object v10, v7, LCc0;->C:Ljava/lang/Boolean;

    .line 701
    .line 702
    if-eqz v10, :cond_1e

    .line 703
    .line 704
    invoke-virtual {v10}, Ljava/lang/Boolean;->booleanValue()Z

    .line 705
    .line 706
    .line 707
    move-result v10

    .line 708
    if-eqz v10, :cond_1c

    .line 709
    .line 710
    const/16 v10, 0x69

    .line 711
    .line 712
    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 713
    .line 714
    .line 715
    goto :goto_16

    .line 716
    :cond_1c
    const/16 v10, 0x70

    .line 717
    .line 718
    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 719
    .line 720
    .line 721
    goto :goto_16

    .line 722
    :cond_1d
    move-object/from16 v11, v18

    .line 723
    .line 724
    :cond_1e
    :goto_16
    if-eqz v6, :cond_21

    .line 725
    .line 726
    iget v10, v7, LCc0;->z:I

    .line 727
    .line 728
    const/4 v13, 0x1

    .line 729
    invoke-static {v10, v13}, Lh10;->e(II)Ljava/lang/String;

    .line 730
    .line 731
    .line 732
    move-result-object v10

    .line 733
    if-eqz v2, :cond_20

    .line 734
    .line 735
    if-eqz v0, :cond_1f

    .line 736
    .line 737
    const-string v0, " @"

    .line 738
    .line 739
    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 740
    .line 741
    .line 742
    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 743
    .line 744
    .line 745
    const-string v0, "fps"

    .line 746
    .line 747
    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 748
    .line 749
    .line 750
    goto :goto_17

    .line 751
    :cond_1f
    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 752
    .line 753
    .line 754
    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 755
    .line 756
    .line 757
    goto :goto_17

    .line 758
    :cond_20
    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 759
    .line 760
    .line 761
    const-string v0, " fps"

    .line 762
    .line 763
    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 764
    .line 765
    .line 766
    :cond_21
    :goto_17
    const/16 v0, 0x34

    .line 767
    .line 768
    if-nez v6, :cond_22

    .line 769
    .line 770
    if-eqz v2, :cond_23

    .line 771
    .line 772
    :cond_22
    iget-object v2, v1, Lcom/mxtech/videoplayer/list/MediaListFragment;->k:LPR;

    .line 773
    .line 774
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 775
    .line 776
    .line 777
    move-result-object v3

    .line 778
    invoke-virtual {v2, v9, v3, v0}, LPR;->a(Lcom/google/android/flexbox/FlexboxLayout;Ljava/lang/String;I)V

    .line 779
    .line 780
    .line 781
    :cond_23
    if-eqz v4, :cond_25

    .line 782
    .line 783
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->length()I

    .line 784
    .line 785
    .line 786
    move-result v2

    .line 787
    if-lez v2, :cond_24

    .line 788
    .line 789
    const/4 v2, 0x0

    .line 790
    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 791
    .line 792
    .line 793
    :cond_24
    iget-object v2, v1, Lcom/mxtech/videoplayer/list/MediaListFragment;->k:LPR;

    .line 794
    .line 795
    iget-object v2, v2, LPR;->m:Lcom/mxtech/videoplayer/a;

    .line 796
    .line 797
    invoke-virtual/range {p0 .. p0}, LLw;->D()J

    .line 798
    .line 799
    .line 800
    move-result-wide v3

    .line 801
    invoke-static {v2, v3, v4}, Landroid/text/format/Formatter;->formatShortFileSize(Landroid/content/Context;J)Ljava/lang/String;

    .line 802
    .line 803
    .line 804
    move-result-object v2

    .line 805
    invoke-virtual {v2}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    .line 806
    .line 807
    .line 808
    move-result-object v2

    .line 809
    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 810
    .line 811
    .line 812
    iget-object v2, v1, Lcom/mxtech/videoplayer/list/MediaListFragment;->k:LPR;

    .line 813
    .line 814
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 815
    .line 816
    .line 817
    move-result-object v3

    .line 818
    invoke-virtual {v2, v9, v3, v0}, LPR;->a(Lcom/google/android/flexbox/FlexboxLayout;Ljava/lang/String;I)V

    .line 819
    .line 820
    .line 821
    :cond_25
    if-eqz v8, :cond_27

    .line 822
    .line 823
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->length()I

    .line 824
    .line 825
    .line 826
    move-result v2

    .line 827
    if-lez v2, :cond_26

    .line 828
    .line 829
    const/4 v2, 0x0

    .line 830
    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 831
    .line 832
    .line 833
    :cond_26
    iget-object v2, v1, Lcom/mxtech/videoplayer/list/MediaListFragment;->k:LPR;

    .line 834
    .line 835
    invoke-virtual/range {p0 .. p0}, LLw;->j()J

    .line 836
    .line 837
    .line 838
    move-result-wide v3

    .line 839
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 840
    .line 841
    .line 842
    move-result-wide v13

    .line 843
    iget-object v2, v2, LPR;->m:Lcom/mxtech/videoplayer/a;

    .line 844
    .line 845
    invoke-static {v2, v3, v4, v13, v14}, LNR0;->n(Landroid/content/Context;JJ)Ljava/lang/String;

    .line 846
    .line 847
    .line 848
    move-result-object v2

    .line 849
    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 850
    .line 851
    .line 852
    iget-object v2, v1, Lcom/mxtech/videoplayer/list/MediaListFragment;->k:LPR;

    .line 853
    .line 854
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 855
    .line 856
    .line 857
    move-result-object v3

    .line 858
    invoke-virtual {v2, v9, v3, v0}, LPR;->a(Lcom/google/android/flexbox/FlexboxLayout;Ljava/lang/String;I)V

    .line 859
    .line 860
    .line 861
    :cond_27
    if-eqz v9, :cond_ds_skip_chips

    iget-object v2, v7, LhA;->F:Lcom/mxtech/media/directory/MediaFile;

    if-eqz v2, :cond_ds_skip_chips

    iget-object v2, v2, Lcom/mxtech/media/directory/MediaFile;->d:Ljava/lang/String;

    sget v3, LV90;->e:I

    invoke-static {v2, v3, v7}, Lcom/ds/player/MkvMediaHelper;->getChipStringsForList(Ljava/lang/String;ILjava/lang/Object;)[Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_ds_skip_chips

    array-length v3, v2

    const/4 v4, 0x0

    :goto_ds_chip
    if-ge v4, v3, :cond_ds_skip_chips

    aget-object v5, v2, v4

    if-eqz v5, :cond_ds_chip_next

    iget-object v6, v1, Lcom/mxtech/videoplayer/list/MediaListFragment;->k:LPR;

    const/16 v0, 0x34

    invoke-virtual {v6, v9, v5, v0}, LPR;->a(Lcom/google/android/flexbox/FlexboxLayout;Ljava/lang/String;I)V

    :cond_ds_chip_next
    add-int/lit8 v4, v4, 0x1

    goto :goto_ds_chip

    :cond_ds_skip_chips
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->length()I

    .line 862
    .line 863
    .line 864
    move-result v0

    .line 865
    if-lez v0, :cond_28

    .line 866
    .line 867
    const/4 v0, 0x0

    .line 868
    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 869
    .line 870
    .line 871
    :cond_28
    iget v0, v7, LCc0;->y:I

    .line 872
    .line 873
    invoke-static {v0}, LPR;->e(I)Ljava/lang/String;

    .line 874
    .line 875
    .line 876
    move-result-object v0

    .line 877
    if-eqz v0, :cond_2b

    .line 878
    .line 879
    sget v2, LV90;->g:I

    .line 880
    .line 881
    const/4 v3, 0x1

    .line 882
    if-ne v2, v3, :cond_29

    .line 883
    .line 884
    move-object/from16 v9, v26

    .line 885
    .line 886
    const/16 v3, 0x8

    .line 887
    .line 888
    invoke-virtual {v9, v3}, Landroid/view/View;->setVisibility(I)V

    .line 889
    .line 890
    .line 891
    goto :goto_18

    .line 892
    :cond_29
    move-object/from16 v9, v26

    .line 893
    .line 894
    const/16 v3, 0x8

    .line 895
    .line 896
    const/4 v4, 0x3

    .line 897
    if-ne v2, v4, :cond_2a

    .line 898
    .line 899
    invoke-virtual {v9, v3}, Landroid/view/View;->setVisibility(I)V

    .line 900
    .line 901
    .line 902
    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 903
    .line 904
    .line 905
    goto :goto_18

    .line 906
    :cond_2a
    invoke-virtual {v9, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 907
    .line 908
    .line 909
    const/4 v0, 0x0

    .line 910
    invoke-virtual {v9, v0}, Landroid/view/View;->setVisibility(I)V

    .line 911
    .line 912
    .line 913
    :cond_2b
    :goto_18
    sget v0, LV90;->e:I

    .line 914
    .line 915
    and-int/lit8 v0, v0, 0x20

    .line 916
    .line 917
    if-eqz v0, :cond_32

    .line 918
    .line 919
    iget-wide v2, v7, LLw;->n:J

    .line 920
    .line 921
    const-wide/16 v8, 0x0

    .line 922
    .line 923
    cmp-long v0, v2, v8

    .line 924
    .line 925
    if-lez v0, :cond_32

    .line 926
    .line 927
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 928
    .line 929
    .line 930
    move-result-wide v2

    .line 931
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->length()I

    .line 932
    .line 933
    .line 934
    move-result v0

    .line 935
    if-lez v0, :cond_2c

    .line 936
    .line 937
    const-string v0, " | "

    .line 938
    .line 939
    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 940
    .line 941
    .line 942
    :cond_2c
    iget-object v0, v1, Lcom/mxtech/videoplayer/list/MediaListFragment;->k:LPR;

    .line 943
    .line 944
    iget-wide v8, v7, LLw;->n:J

    .line 945
    .line 946
    sub-long v13, v2, v8

    .line 947
    .line 948
    const-wide v5, 0x7fffffffffffffffL

    .line 949
    .line 950
    .line 951
    .line 952
    .line 953
    const-wide/32 v18, 0xea60

    .line 954
    .line 955
    .line 956
    cmp-long v4, v13, v18

    .line 957
    .line 958
    if-gez v4, :cond_2d

    .line 959
    .line 960
    add-long v8, v8, v18

    .line 961
    .line 962
    iput-wide v8, v0, LPR;->x:J

    .line 963
    .line 964
    iget-object v0, v0, LPR;->n:LuV;

    .line 965
    .line 966
    const v4, 0x7f1205ac

    .line 967
    .line 968
    .line 969
    invoke-virtual {v0, v4}, LuV;->getString(I)Ljava/lang/String;

    .line 970
    .line 971
    .line 972
    move-result-object v0

    .line 973
    goto/16 :goto_1a

    .line 974
    .line 975
    :cond_2d
    const-wide v20, 0x9a7ec800L

    .line 976
    .line 977
    .line 978
    .line 979
    .line 980
    cmp-long v4, v13, v20

    .line 981
    .line 982
    if-gez v4, :cond_30

    .line 983
    .line 984
    const-wide/32 v20, 0x36ee80

    .line 985
    .line 986
    .line 987
    cmp-long v4, v13, v20

    .line 988
    .line 989
    if-gez v4, :cond_2e

    .line 990
    .line 991
    div-long v13, v13, v18

    .line 992
    .line 993
    long-to-int v4, v13

    .line 994
    const/4 v10, 0x1

    .line 995
    add-int/lit8 v13, v4, 0x1

    .line 996
    .line 997
    int-to-long v13, v13

    .line 998
    mul-long v13, v13, v18

    .line 999
    .line 1000
    add-long/2addr v13, v8

    .line 1001
    iput-wide v13, v0, LPR;->x:J

    .line 1002
    .line 1003
    const v0, 0x7f100010

    .line 1004
    .line 1005
    .line 1006
    const/4 v10, 0x1

    .line 1007
    goto :goto_19

    .line 1008
    :cond_2e
    const-wide/32 v18, 0x5265c00

    .line 1009
    .line 1010
    .line 1011
    cmp-long v4, v13, v18

    .line 1012
    .line 1013
    if-gez v4, :cond_2f

    .line 1014
    .line 1015
    div-long v13, v13, v20

    .line 1016
    .line 1017
    long-to-int v4, v13

    .line 1018
    const/4 v10, 0x1

    .line 1019
    add-int/lit8 v13, v4, 0x1

    .line 1020
    .line 1021
    int-to-long v13, v13

    .line 1022
    mul-long v13, v13, v20

    .line 1023
    .line 1024
    add-long/2addr v13, v8

    .line 1025
    iput-wide v13, v0, LPR;->x:J

    .line 1026
    .line 1027
    const v0, 0x7f10000b

    .line 1028
    .line 1029
    .line 1030
    goto :goto_19

    .line 1031
    :cond_2f
    const/4 v10, 0x1

    .line 1032
    div-long v13, v13, v18

    .line 1033
    .line 1034
    long-to-int v4, v13

    .line 1035
    add-int/lit8 v13, v4, 0x1

    .line 1036
    .line 1037
    int-to-long v13, v13

    .line 1038
    mul-long v13, v13, v18

    .line 1039
    .line 1040
    add-long/2addr v13, v8

    .line 1041
    iput-wide v13, v0, LPR;->x:J

    .line 1042
    .line 1043
    const v0, 0x7f100008

    .line 1044
    .line 1045
    .line 1046
    :goto_19
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1047
    .line 1048
    .line 1049
    move-result-object v8

    .line 1050
    new-array v9, v10, [Ljava/lang/Object;

    .line 1051
    .line 1052
    const/4 v13, 0x0

    .line 1053
    aput-object v8, v9, v13

    .line 1054
    .line 1055
    invoke-static {v0, v4, v9}, Lut0;->j(II[Ljava/lang/Object;)Ljava/lang/String;

    .line 1056
    .line 1057
    .line 1058
    move-result-object v0

    .line 1059
    new-array v4, v10, [Ljava/lang/Object;

    .line 1060
    .line 1061
    aput-object v0, v4, v13

    .line 1062
    .line 1063
    const v0, 0x7f1205aa

    .line 1064
    .line 1065
    .line 1066
    invoke-static {v0, v4}, Lut0;->n(I[Ljava/lang/Object;)Ljava/lang/String;

    .line 1067
    .line 1068
    .line 1069
    move-result-object v0

    .line 1070
    goto :goto_1a

    .line 1071
    :cond_30
    const/4 v10, 0x1

    .line 1072
    const/4 v13, 0x0

    .line 1073
    iput-wide v5, v0, LPR;->x:J

    .line 1074
    .line 1075
    iget-object v0, v0, LPR;->m:Lcom/mxtech/videoplayer/a;

    .line 1076
    .line 1077
    invoke-static {v0, v8, v9, v10}, Landroid/text/format/DateUtils;->getRelativeTimeSpanString(Landroid/content/Context;JZ)Ljava/lang/CharSequence;

    .line 1078
    .line 1079
    .line 1080
    move-result-object v0

    .line 1081
    new-array v4, v10, [Ljava/lang/Object;

    .line 1082
    .line 1083
    aput-object v0, v4, v13

    .line 1084
    .line 1085
    const v0, 0x7f1205ab

    .line 1086
    .line 1087
    .line 1088
    invoke-static {v0, v4}, Lut0;->n(I[Ljava/lang/Object;)Ljava/lang/String;

    .line 1089
    .line 1090
    .line 1091
    move-result-object v0

    .line 1092
    :goto_1a
    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1093
    .line 1094
    .line 1095
    iget-object v0, v1, Lcom/mxtech/videoplayer/list/MediaListFragment;->k:LPR;

    .line 1096
    .line 1097
    iget-wide v8, v0, LPR;->x:J

    .line 1098
    .line 1099
    cmp-long v0, v8, v5

    .line 1100
    .line 1101
    if-eqz v0, :cond_32

    .line 1102
    .line 1103
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    .line 1104
    .line 1105
    .line 1106
    move-result-wide v8

    .line 1107
    iget-object v0, v1, Lcom/mxtech/videoplayer/list/MediaListFragment;->k:LPR;

    .line 1108
    .line 1109
    iget-wide v13, v0, LPR;->x:J

    .line 1110
    .line 1111
    sub-long/2addr v13, v2

    .line 1112
    add-long/2addr v13, v8

    .line 1113
    iget-wide v2, v1, Lcom/mxtech/videoplayer/list/MediaListFragment;->H:J

    .line 1114
    .line 1115
    cmp-long v4, v13, v2

    .line 1116
    .line 1117
    if-gez v4, :cond_32

    .line 1118
    .line 1119
    cmp-long v4, v2, v5

    .line 1120
    .line 1121
    if-eqz v4, :cond_31

    .line 1122
    .line 1123
    iget-object v0, v0, LPR;->o:Landroid/os/Handler;

    .line 1124
    .line 1125
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1126
    .line 1127
    .line 1128
    :cond_31
    iput-wide v13, v1, Lcom/mxtech/videoplayer/list/MediaListFragment;->H:J

    .line 1129
    .line 1130
    iget-object v0, v1, Lcom/mxtech/videoplayer/list/MediaListFragment;->k:LPR;

    .line 1131
    .line 1132
    iget-object v0, v0, LPR;->o:Landroid/os/Handler;

    .line 1133
    .line 1134
    invoke-virtual {v0, v1, v13, v14}, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;J)Z

    .line 1135
    .line 1136
    .line 1137
    :cond_32
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->length()I

    .line 1138
    .line 1139
    .line 1140
    move-result v0

    .line 1141
    if-lez v0, :cond_33

    .line 1142
    .line 1143
    move-object/from16 v0, v28

    .line 1144
    .line 1145
    invoke-virtual {v0, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1146
    .line 1147
    .line 1148
    const/4 v2, 0x0

    .line 1149
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 1150
    .line 1151
    .line 1152
    move-object/from16 v2, v24

    .line 1153
    .line 1154
    const/4 v0, 0x1

    .line 1155
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 1156
    .line 1157
    .line 1158
    const/16 v3, 0x8

    .line 1159
    .line 1160
    goto :goto_1b

    .line 1161
    :cond_33
    move-object/from16 v2, v24

    .line 1162
    .line 1163
    move-object/from16 v0, v28

    .line 1164
    .line 1165
    const/16 v3, 0x8

    .line 1166
    .line 1167
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 1168
    .line 1169
    .line 1170
    const/4 v0, 0x2

    .line 1171
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 1172
    .line 1173
    .line 1174
    :goto_1b
    sget v0, LV90;->e:I

    .line 1175
    .line 1176
    and-int/2addr v0, v3

    .line 1177
    if-eqz v0, :cond_34

    .line 1178
    .line 1179
    iget-object v0, v1, Lcom/mxtech/videoplayer/list/MediaListFragment;->r:LUd;

    .line 1180
    .line 1181
    iget v0, v0, LUd;->d:I

    .line 1182
    .line 1183
    and-int/lit16 v0, v0, 0x100

    .line 1184
    .line 1185
    if-eqz v0, :cond_35

    .line 1186
    .line 1187
    :cond_34
    move-object/from16 v4, v29

    .line 1188
    .line 1189
    const/16 v0, 0x8

    .line 1190
    .line 1191
    goto/16 :goto_1d

    .line 1192
    .line 1193
    :cond_35
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->length()I

    .line 1194
    .line 1195
    .line 1196
    move-result v0

    .line 1197
    if-lez v0, :cond_36

    .line 1198
    .line 1199
    const/4 v0, 0x0

    .line 1200
    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 1201
    .line 1202
    .line 1203
    :cond_36
    iget-object v0, v7, LLw;->r:Ljava/lang/String;

    .line 1204
    .line 1205
    if-nez v0, :cond_37

    .line 1206
    .line 1207
    invoke-virtual/range {p0 .. p0}, LhA;->f()Ljava/lang/String;

    .line 1208
    .line 1209
    .line 1210
    move-result-object v0

    .line 1211
    iput-object v0, v7, LLw;->r:Ljava/lang/String;

    .line 1212
    .line 1213
    :cond_37
    iget-object v0, v7, LLw;->r:Ljava/lang/String;

    .line 1214
    .line 1215
    iget-object v3, v7, LhA;->F:Lcom/mxtech/media/directory/MediaFile;

    .line 1216
    .line 1217
    iget-boolean v3, v3, Lcom/mxtech/media/directory/MediaFile;->B:Z

    .line 1218
    .line 1219
    if-nez v3, :cond_39

    .line 1220
    .line 1221
    const/16 v4, 0x2f

    .line 1222
    .line 1223
    const/16 v5, 0x9

    .line 1224
    .line 1225
    invoke-virtual {v0, v4, v5}, Ljava/lang/String;->indexOf(II)I

    .line 1226
    .line 1227
    .line 1228
    move-result v4

    .line 1229
    const/4 v5, -0x1

    .line 1230
    if-ne v4, v5, :cond_38

    .line 1231
    .line 1232
    const-string v0, ""

    .line 1233
    .line 1234
    goto :goto_1c

    .line 1235
    :cond_38
    invoke-virtual {v0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 1236
    .line 1237
    .line 1238
    move-result-object v0

    .line 1239
    goto :goto_1c

    .line 1240
    :cond_39
    const-string v4, "/storage/emulated/0/Android/media/com.whatsapp"

    .line 1241
    .line 1242
    invoke-virtual {v0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 1243
    .line 1244
    .line 1245
    move-result v4

    .line 1246
    if-eqz v4, :cond_3a

    .line 1247
    .line 1248
    const/16 v4, 0x2e

    .line 1249
    .line 1250
    invoke-virtual {v0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 1251
    .line 1252
    .line 1253
    move-result-object v0

    .line 1254
    goto :goto_1c

    .line 1255
    :cond_3a
    const/16 v4, 0x13

    .line 1256
    .line 1257
    invoke-virtual {v0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 1258
    .line 1259
    .line 1260
    move-result-object v0

    .line 1261
    :goto_1c
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    .line 1262
    .line 1263
    .line 1264
    move-result v4

    .line 1265
    if-nez v4, :cond_3b

    .line 1266
    .line 1267
    const/4 v4, 0x1

    .line 1268
    invoke-virtual {v0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 1269
    .line 1270
    .line 1271
    move-result-object v0

    .line 1272
    :cond_3b
    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1273
    .line 1274
    .line 1275
    invoke-virtual {v2, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1276
    .line 1277
    .line 1278
    const/4 v0, 0x0

    .line 1279
    invoke-virtual {v2, v0}, Landroid/view/View;->setVisibility(I)V

    .line 1280
    .line 1281
    .line 1282
    move-object/from16 v4, v29

    .line 1283
    .line 1284
    invoke-virtual {v4, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 1285
    .line 1286
    .line 1287
    if-nez v3, :cond_3c

    .line 1288
    .line 1289
    const v0, 0x7f08060e

    .line 1290
    .line 1291
    .line 1292
    invoke-virtual {v4, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 1293
    .line 1294
    .line 1295
    goto/16 :goto_21

    .line 1296
    .line 1297
    :cond_3c
    const v0, 0x7f08060d

    .line 1298
    .line 1299
    .line 1300
    invoke-virtual {v4, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 1301
    .line 1302
    .line 1303
    goto/16 :goto_21

    .line 1304
    .line 1305
    :goto_1d
    invoke-virtual {v2, v0}, Landroid/view/View;->setVisibility(I)V

    .line 1306
    .line 1307
    .line 1308
    invoke-virtual {v4, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 1309
    .line 1310
    .line 1311
    goto/16 :goto_21

    .line 1312
    .line 1313
    :cond_3d
    move-object/from16 v9, v26

    .line 1314
    .line 1315
    const/16 v0, 0x8

    .line 1316
    .line 1317
    iget v5, v7, LCc0;->y:I

    .line 1318
    .line 1319
    invoke-static {v5}, LPR;->e(I)Ljava/lang/String;

    .line 1320
    .line 1321
    .line 1322
    move-result-object v5

    .line 1323
    if-eqz v5, :cond_3e

    .line 1324
    .line 1325
    invoke-virtual {v9, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1326
    .line 1327
    .line 1328
    const/4 v5, 0x0

    .line 1329
    invoke-virtual {v9, v5}, Landroid/view/View;->setVisibility(I)V

    .line 1330
    .line 1331
    .line 1332
    :cond_3e
    move-object/from16 v5, v27

    .line 1333
    .line 1334
    invoke-virtual {v5, v0}, Landroid/view/View;->setVisibility(I)V

    .line 1335
    .line 1336
    .line 1337
    iget-object v0, v7, LhA;->L:[Lcom/mxtech/media/directory/MediaFile;

    .line 1338
    .line 1339
    if-eqz v0, :cond_3f

    .line 1340
    .line 1341
    array-length v9, v0

    .line 1342
    const/4 v10, 0x0

    .line 1343
    :goto_1e
    if-ge v10, v9, :cond_3f

    .line 1344
    .line 1345
    aget-object v11, v0, v10

    .line 1346
    .line 1347
    iget-object v11, v11, Lcom/mxtech/media/directory/MediaFile;->d:Ljava/lang/String;

    .line 1348
    .line 1349
    invoke-static {v11}, Lcu0;->h(Ljava/lang/String;)I

    .line 1350
    .line 1351
    .line 1352
    move-result v11

    .line 1353
    if-ltz v11, :cond_40

    .line 1354
    .line 1355
    const/4 v13, 0x0

    .line 1356
    invoke-virtual {v5, v13}, Landroid/view/View;->setVisibility(I)V

    .line 1357
    .line 1358
    .line 1359
    aget-object v0, v2, v11

    .line 1360
    .line 1361
    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1362
    .line 1363
    .line 1364
    iget-object v0, v1, Lcom/mxtech/videoplayer/list/MediaListFragment;->k:LPR;

    .line 1365
    .line 1366
    const v2, 0x7f060607

    .line 1367
    .line 1368
    .line 1369
    invoke-virtual {v0, v5, v2}, LPR;->g(Landroid/widget/TextView;I)V

    .line 1370
    .line 1371
    .line 1372
    :cond_3f
    const/4 v11, 0x1

    .line 1373
    goto :goto_1f

    .line 1374
    :cond_40
    const/4 v11, 0x1

    .line 1375
    add-int/2addr v10, v11

    .line 1376
    goto :goto_1e

    .line 1377
    :goto_1f
    iget-byte v0, v7, LhA;->J:B

    .line 1378
    .line 1379
    if-lez v0, :cond_43

    .line 1380
    .line 1381
    const/4 v0, 0x0

    .line 1382
    :goto_20
    const v2, 0x7f060609

    .line 1383
    .line 1384
    .line 1385
    if-ge v0, v8, :cond_42

    .line 1386
    .line 1387
    iget v9, v7, LhA;->K:I

    .line 1388
    .line 1389
    shl-int v10, v11, v0

    .line 1390
    .line 1391
    and-int/2addr v9, v10

    .line 1392
    if-eqz v9, :cond_41

    .line 1393
    .line 1394
    sget-object v9, Lcom/mxtech/media/FFPlayer;->a0:[Ljava/lang/String;

    .line 1395
    .line 1396
    aget-object v9, v9, v0

    .line 1397
    .line 1398
    aget v10, v4, v0

    .line 1399
    .line 1400
    aget-object v11, v3, v0

    .line 1401
    .line 1402
    if-eqz v9, :cond_41

    .line 1403
    .line 1404
    if-ltz v10, :cond_41

    .line 1405
    .line 1406
    const/4 v9, 0x0

    .line 1407
    invoke-virtual {v5, v9}, Landroid/view/View;->setVisibility(I)V

    .line 1408
    .line 1409
    .line 1410
    invoke-virtual {v5, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1411
    .line 1412
    .line 1413
    iget-object v0, v1, Lcom/mxtech/videoplayer/list/MediaListFragment;->k:LPR;

    .line 1414
    .line 1415
    invoke-virtual {v0, v5, v2}, LPR;->g(Landroid/widget/TextView;I)V

    .line 1416
    .line 1417
    .line 1418
    goto :goto_21

    .line 1419
    :cond_41
    const/4 v9, 0x0

    .line 1420
    const/4 v2, 0x1

    .line 1421
    add-int/2addr v0, v2

    .line 1422
    const/4 v11, 0x1

    .line 1423
    goto :goto_20

    .line 1424
    :cond_42
    const/4 v9, 0x0

    .line 1425
    invoke-virtual {v5, v9}, Landroid/view/View;->setVisibility(I)V

    .line 1426
    .line 1427
    .line 1428
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1429
    .line 1430
    .line 1431
    iget-object v0, v1, Lcom/mxtech/videoplayer/list/MediaListFragment;->k:LPR;

    .line 1432
    .line 1433
    invoke-virtual {v0, v5, v2}, LPR;->g(Landroid/widget/TextView;I)V

    .line 1434
    .line 1435
    .line 1436
    :cond_43
    :goto_21
    iget-boolean v0, v1, Lcom/mxtech/videoplayer/list/MediaListFragment;->p:Z

    .line 1437
    .line 1438
    if-eqz v0, :cond_4e

    .line 1439
    .line 1440
    iget-boolean v0, v7, LhA;->G:Z

    .line 1441
    .line 1442
    const/4 v2, 0x1

    .line 1443
    xor-int/2addr v0, v2

    .line 1444
    if-eqz v23, :cond_45

    .line 1445
    .line 1446
    iget-object v2, v7, LhA;->P:Lcom/mxtech/media/directory/MediaFile;

    .line 1447
    .line 1448
    if-eqz v2, :cond_44

    .line 1449
    .line 1450
    or-int/lit8 v0, v0, 0x4

    .line 1451
    .line 1452
    :cond_44
    iget-boolean v2, v7, LhA;->O:Z

    .line 1453
    .line 1454
    if-nez v2, :cond_45

    .line 1455
    .line 1456
    const/4 v2, 0x2

    .line 1457
    or-int/2addr v0, v2

    .line 1458
    :cond_45
    if-eqz v0, :cond_49

    .line 1459
    .line 1460
    iget v1, v7, LhA;->M:I

    .line 1461
    .line 1462
    not-int v1, v1

    .line 1463
    and-int/2addr v0, v1

    .line 1464
    if-eqz v0, :cond_4e

    .line 1465
    .line 1466
    sget v1, LV90;->e:I

    .line 1467
    .line 1468
    const/4 v2, 0x1

    .line 1469
    and-int/2addr v1, v2

    .line 1470
    if-eqz v1, :cond_48

    .line 1471
    .line 1472
    if-eqz v12, :cond_46

    .line 1473
    .line 1474
    iget-object v1, v12, LBw0;->c:Landroid/graphics/Bitmap;

    .line 1475
    .line 1476
    if-eqz v1, :cond_46

    .line 1477
    .line 1478
    move-object v11, v1

    .line 1479
    const/4 v1, 0x0

    .line 1480
    goto :goto_22

    .line 1481
    :cond_46
    and-int/lit8 v1, v0, 0x6

    .line 1482
    .line 1483
    if-nez v1, :cond_48

    .line 1484
    .line 1485
    iget-object v1, v7, LhA;->P:Lcom/mxtech/media/directory/MediaFile;

    .line 1486
    .line 1487
    if-eqz v1, :cond_47

    .line 1488
    .line 1489
    or-int/lit8 v0, v0, 0x4

    .line 1490
    .line 1491
    :cond_47
    iget-boolean v1, v7, LhA;->O:Z

    .line 1492
    .line 1493
    if-nez v1, :cond_48

    .line 1494
    .line 1495
    const/4 v1, 0x2

    .line 1496
    or-int/2addr v0, v1

    .line 1497
    :cond_48
    const/4 v1, 0x0

    .line 1498
    const/4 v11, 0x0

    .line 1499
    :goto_22
    invoke-virtual {v7, v0, v11, v1}, LhA;->L(ILandroid/graphics/Bitmap;Z)V

    .line 1500
    .line 1501
    .line 1502
    goto :goto_25

    .line 1503
    :cond_49
    sget v0, LV90;->e:I

    .line 1504
    .line 1505
    const/4 v2, 0x1

    .line 1506
    and-int/2addr v0, v2

    .line 1507
    if-eqz v0, :cond_4e

    .line 1508
    .line 1509
    sget v0, LV90;->g:I

    .line 1510
    .line 1511
    const/4 v2, 0x2

    .line 1512
    if-ne v0, v2, :cond_4e

    .line 1513
    .line 1514
    iget v2, v7, LCc0;->y:I

    .line 1515
    .line 1516
    if-lez v2, :cond_4e

    .line 1517
    .line 1518
    if-eqz v12, :cond_4a

    .line 1519
    .line 1520
    iget-boolean v3, v12, LBw0;->b:Z

    .line 1521
    .line 1522
    if-nez v3, :cond_4e

    .line 1523
    .line 1524
    :cond_4a
    if-eqz v12, :cond_4b

    .line 1525
    .line 1526
    iget-object v3, v12, LBw0;->c:Landroid/graphics/Bitmap;

    .line 1527
    .line 1528
    goto :goto_23

    .line 1529
    :cond_4b
    const/4 v3, 0x0

    .line 1530
    :goto_23
    iget-object v1, v1, Lcom/mxtech/videoplayer/list/MediaListFragment;->k:LPR;

    .line 1531
    .line 1532
    iget-object v1, v1, LPR;->s:LDw0;

    .line 1533
    .line 1534
    const/4 v4, 0x2

    .line 1535
    if-ne v0, v4, :cond_4c

    .line 1536
    .line 1537
    invoke-static {v2}, LPR;->e(I)Ljava/lang/String;

    .line 1538
    .line 1539
    .line 1540
    move-result-object v0

    .line 1541
    move-object/from16 v16, v0

    .line 1542
    .line 1543
    goto :goto_24

    .line 1544
    :cond_4c
    const/16 v16, 0x0

    .line 1545
    .line 1546
    :goto_24
    iget-object v6, v7, LhA;->P:Lcom/mxtech/media/directory/MediaFile;

    .line 1547
    .line 1548
    iget-object v0, v1, LDw0;->f:Landroid/os/HandlerThread;

    .line 1549
    .line 1550
    if-nez v0, :cond_4d

    .line 1551
    .line 1552
    new-instance v0, Landroid/os/HandlerThread;

    .line 1553
    .line 1554
    const-string v2, "MX.ThumbShaper"

    .line 1555
    .line 1556
    invoke-direct {v0, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 1557
    .line 1558
    .line 1559
    iput-object v0, v1, LDw0;->f:Landroid/os/HandlerThread;

    .line 1560
    .line 1561
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 1562
    .line 1563
    .line 1564
    new-instance v0, Landroid/os/Handler;

    .line 1565
    .line 1566
    iget-object v2, v1, LDw0;->f:Landroid/os/HandlerThread;

    .line 1567
    .line 1568
    invoke-virtual {v2}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    .line 1569
    .line 1570
    .line 1571
    move-result-object v2

    .line 1572
    invoke-direct {v0, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 1573
    .line 1574
    .line 1575
    iput-object v0, v1, LDw0;->g:Landroid/os/Handler;

    .line 1576
    .line 1577
    :cond_4d
    iget-object v8, v1, LDw0;->g:Landroid/os/Handler;

    .line 1578
    .line 1579
    new-instance v9, LDw0$c;

    .line 1580
    .line 1581
    iget-object v5, v7, LLw;->k:Landroid/net/Uri;

    .line 1582
    .line 1583
    move-object v0, v9

    .line 1584
    move-object v2, v3

    .line 1585
    move-object/from16 v3, v16

    .line 1586
    .line 1587
    move-object/from16 v4, p0

    .line 1588
    .line 1589
    invoke-direct/range {v0 .. v6}, LDw0$c;-><init>(LDw0;Landroid/graphics/Bitmap;Ljava/lang/String;LhA;Landroid/net/Uri;Lcom/mxtech/media/directory/MediaFile;)V

    .line 1590
    .line 1591
    .line 1592
    invoke-virtual {v8, v9}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1593
    .line 1594
    .line 1595
    iget v0, v7, LhA;->N:I

    .line 1596
    .line 1597
    const/4 v1, 0x1

    .line 1598
    add-int/2addr v0, v1

    .line 1599
    iput v0, v7, LhA;->N:I

    .line 1600
    .line 1601
    :cond_4e
    :goto_25
    return-void
.end method
