#define N_NO_MAIN
#include "rank7_defect_projN_22.cpp"

// Rank-one cross products via 3x3 trace matrices. For each pair of normalized
// row and image 3-spaces and each scalar t, record the nonzero rank-one matrices
// as outer products of a 3-bit column and a 3-bit row.
struct Aff { uint32_t off; uint8_t n; };
vector<uint32_t> aff;
vector<uint8_t> av;
size_t aindex(int r,int i,int c,int f){return (size_t(r)*7+c-1)*2667+i*7+f-1;}
void affineMasks(){aff.resize(381*381*49);uint8_t vmap[381][256];for(int i=0;i<381;i++)for(int x=0;x<256;x++)vmap[i][x]=tr[orbit3[i][0]][x]+2*tr[orbit3[i][1]][x]+4*tr[orbit3[i][2]][x];
 for(int r=0;r<381;r++)for(int i=0;i<381;i++){uint8_t tmp[49][255],cnt[49]{};auto b=orbit3[i];auto v=vmap[r];for(int t=1;t<256;t++){int x=v[mul[t][b[0]]],y=v[mul[t][b[1]]],z=v[mul[t][b[2]]];int c=x?x:y?y:z;if(!c||(x&&x!=c)||(y&&y!=c)||(z&&z!=c))continue;int f=(!!x)+2*(!!y)+4*(!!z),j=(c-1)*7+f-1;tmp[j][cnt[j]++]=t;}for(int j=0;j<49;j++){assert(av.size()<(1<<24));aff[aindex(r,i,j/7+1,j%7+1)]=(uint32_t)av.size()|(uint32_t(cnt[j])<<24);av.insert(av.end(),tmp[j],tmp[j]+cnt[j]);}}
 fprintf(stderr,"affine rank-one table %zu slots %zu entries\n",aff.size(),av.size());}
// On Fix(A), the other two maps vanish. Each of the three scalar adjustments
// must itself be a valid scalar prefix. This is equivalent to three distinct
// tests in every pair coset, after checking against 1.
Bits spbits[256],scaledsp[256];
void prepScalarBits(){for(int r=2;r<256;r++){spbits[r]={};scaledsp[r]={};for(int x:row[r].S){spbits[r].add(x);scaledsp[r].add(mul[x][inv[r]]);}}}
Bits scalarFixedMask(int p,int q,int f,int g,const int*rr,const int*cc){int z=p^q;if(!row[z].cls[f^g])return {};Bits bad=shift(spbits[p],f);bad|=shift(spbits[q],g);bad|=shift(spbits[z],f^g);for(int j=0;j<4;j++){bad|=shift(spbits[rr[j]],cc[j]);bad|=shift(scaledsp[rr[j]],mul[cc[j]][inv[rr[j]]]);}bad.add(0);return ~bad;}
struct CP{u64 lines=0,scalar=0,defects=0,pairs=0,rel=0,mask=0,structok=0,rankok=0,local=0,cross=0,leaves=0;};
void orientP(int a,int p,int q,CP&n,FILE*out){int z=p^q;auto &P=row[p],&Q=row[q],&L=row[z];assert(P.S.size()==16&&Q.S.size()==16);
 int ratios[3][4],kk=0;for(int e=0;e<2;e++)for(int h=0;h<2;h++){ratios[0][kk]=mul[p^e][inv[q^h]];ratios[1][kk]=mul[p^e][inv[z^h]];ratios[2][kk]=mul[q^e][inv[z^h]];kk++;}
 vector<int> gl[16];for(int g=0;g<256;g++)if(emod[g]==g&&Q.cls[g])gl[Q.cls[g]].push_back(g);
 struct G{int g,c[4];Bits good;};
 for(int fi=1;fi<(int)P.reps.size();fi++){int f=P.reps[fi];auto pa=loc3[p][fi];
 for(int gj=1;gj<(int)Q.reps.size();gj++){auto qb=loc3[q][gj];G gs[4];int ng=0;for(int g:gl[gj]){G v{g,{},{}};bool ok=true;for(int j=0;j<4;j++){int r=ratios[0][j];v.c[j]=f^mul[r][g];if(!row[r].cls[v.c[j]]){ok=false;break;}}if(ok){v.good=scalarFixedMask(p,q,f,g,ratios[0],v.c);if(v.good.size()){gs[ng++]=v;n.scalar++;}}}if(!ng)continue;
 Bits D;for(int j=0;j<ng;j++)D|=gs[j].good;D.each([&](int d){auto &ps=pa.rec->high[mul[d][inv[pa.s]]],&qs=qb.rec->high[mul[d][inv[qb.s]]];if(ps.empty()||qs.empty())return;int good[4],nn=0;for(int j=0;j<ng;j++)if(gs[j].good.has(d)){good[nn++]=j;n.defects++;}assert(nn);
 for(auto &A:ps)if(A.typ)for(auto &B:qs)if(B.typ){n.pairs++;uint32_t L=aff[aindex(A.ri,B.ii,A.code,B.flag)];if(!(L>>24))continue;uint32_t M=aff[aindex(B.ri,A.ii,B.code,A.flag)];if(!(M>>24))continue;Aff l{L&0xffffff,uint8_t(L>>24)},m{M&0xffffff,uint8_t(M>>24)};int product=mul[A.is][B.is];for(int j=0;j<l.n;j++){n.rel++;int t=av[l.off+j],s=mul[product][inv[t]];bool yes=false;for(int k=0;k<m.n;k++)if(av[m.off+k]==s){yes=true;break;}if(!yes)continue;n.mask++;int k=mul[t][inv[B.is]];assert(app(A.B,mul[k][B.w])==A.u&&mul[k][app(B.B,mul[inv[k]][A.w])]==mul[k][B.u]);n.structok++;Mat Y=conjugate(B.B,k),T=scal[1]^A.B^Y;if(matrank(T)!=3||square(T)==T)continue;n.rankok++;for(int l=0;l<nn;l++){auto &v=gs[good[l]];if(!localOK(z,f^v.g^d,d,T))continue;n.local++;bool pass2=true;for(int j=0;j<4;j++)if(!crossOK(ratios[0][j],v.c[j],d,A.B,Y)){pass2=false;break;}if(!pass2)continue;n.cross++;n.leaves++;fprintf(out,"%d %d %d %d %d %d %llu %llu\n",a,p,q,f,v.g,d,(unsigned long long)A.B,(unsigned long long)Y);}
 }
 }});
 }
 }
}
vector<int> frobStabilizer(int a){Key E={0,1,a,a^1};sort(E.begin(),E.end());Key Q=E;vector<int>K;for(int k=0;k<8;k++){for(int c:E)if(c&&scale(Q,c)==E){K.push_back(k);break;}for(int&x:Q)x=mul[x][x];sort(Q.begin(),Q.end());}return K;}
bool canonicalLine(int p,int q,const vector<int>&K){Key v={p,q,p^q};Key w=v;for(int k=0;k<8;k++){if(find(K.begin(),K.end(),k)!=K.end()){Key f=w;for(int&x:f)x&=254;sort(f.begin(),f.end());if(f<v)return false;}for(int&x:w)x=mul[x][x];}return true;}
void scanP(int a,int lo,int hi,const char*path){prepare3(a);prepScalarBits();auto K=frobStabilizer(a);CP n;FILE*out=fopen(path,"w");assert(out);int tid=-1;for(int p=2;p<256;p+=2)for(int q=p+2;q<256;q+=2)if((p^q)>q){tid++;if(tid<lo||tid>=hi)continue;int v[]={p,q,p^q};vector<int>g;for(int x:v)if(row[x].S.size()==16)g.push_back(x);if(g.size()<2||!canonicalLine(p,q,K))continue;n.lines++;orientP(a,g[0],g[1],n,out);}assert(tid==2666);fclose(out);printf("NONPROJ %d %d %d lines %llu scalar %llu defects %llu pairs %llu relatives %llu masks %llu struct %llu rank %llu local %llu cross %llu leaves %llu\n",a,lo,hi,(unsigned long long)n.lines,(unsigned long long)n.scalar,(unsigned long long)n.defects,(unsigned long long)n.pairs,(unsigned long long)n.rel,(unsigned long long)n.mask,(unsigned long long)n.structok,(unsigned long long)n.rankok,(unsigned long long)n.local,(unsigned long long)n.cross,(unsigned long long)n.leaves);fflush(stdout);}
int main(int argc,char**argv){init();for(int h=0;h<256;h++){int v=0;for(int j=0;j<8;j++)if(tr[h][1<<j])v|=1<<j;fromTrace[v]=h;}for(int x=0;x<256;x++)for(int j=0;j<8;j++)scal[x]|=Mat(mul[x][1<<j])<<(8*j);gen_cosets();for(auto&[C,_]:records)HR[C];prepOrbits();for(rowId=0;rowId<381;rowId++){prep(orbit3[rowId]);for(auto&[C,rec]:HR)analyzeHigh(C,rec);}u64 np=0,nh=0;for(auto&[C,rec]:HR){np+=rec.projs.size();for(auto&v:rec.high)nh+=v.size();}assert(np==235026&&nh==6989644);fprintf(stderr,"local high maps %llu projections %llu\n",(unsigned long long)nh,(unsigned long long)np);affineMasks();if(argc==2&&string(argv[1])=="weight4"){for(int i=0;i<7;i++){int a=tops[i];prepare3(a);vector<int>N;for(int p=2;p<256;p+=2)if(row[p].S.size()!=16)N.push_back(p);assert(N.size()==3);Key v={N[0]^N[1],N[0]^N[2],N[1]^N[2]};sort(v.begin(),v.end());assert((v[0]^v[1])==v[2]);int tid=-1,target=-1;for(int p=2;p<256;p+=2)for(int q=p+2;q<256;q+=2)if((p^q)>q){tid++;if(p==v[0]&&q==v[1])target=tid;}assert(target>=0);char path[100];snprintf(path,sizeof(path),"weight4-%d.wit",i);scanP(a,target,target+1,path);}return 0;}if(argc==5)scanP(tops[atoi(argv[1])],atoi(argv[2]),atoi(argv[3]),argv[4]);else if(argc==3){for(int i=atoi(argv[1]);i<atoi(argv[2]);i++){char path[100];snprintf(path,sizeof(path),"nonproj-%d.wit",i);scanP(tops[i],0,2667,path);}}else return 2;}
