#define HIGH_NO_MAIN
#include "rank7_defect_proj3_22.cpp"

// Rank <=3 local maps, normalized by trace-row scalar conjugation.
struct LM {Mat M;uint16_t ro,io;uint8_t is,rk;uint32_t si;};
vector<array<uint8_t,256>> slopes;
vector<vector<uint8_t>> kernelPts;
struct Rec {vector<Mat> raw2;vector<LM> L;};
map<Key,Rec> AR;
vector<Bas> orb;
vector<Key> orbval;
int orbitOffset(int r){return r==1?0:r==2?1:44;}
Orb supportOrb(Bas b,int r){if(r==1)return {0,(uint8_t)b[0]};Orb x=(r==2?om2:om3).at(spkey(expand(b)));x.i+=orbitOffset(r);return x;}
LM localMap(Mat R,int rk){Orb h=supportOrb(rowbasis(R),rk),v=supportOrb(imbasis(R),rk);assert(h.s==1);array<uint8_t,256>S{};for(int t=1;t<256;t++)S[t]=mul[app(R,t)][inv[t]];uint32_t si=slopes.size();slopes.push_back(S);return {R,h.i,v.i,v.s,(uint8_t)rk,si};}
void analyzeAdd(const Key&C,Rec&rec){Bits M[8];for(int v=1;v<8;v++){Bits bad;for(int x:C)bad|=prod[v][x];M[v]=~bad;assert(M[v].has(0));}
 int p=1,q=2,r=4;for(int i=1;i<8;i++)if(M[i].size()<M[p].size())p=i;q=(p==1?2:1);for(int i=1;i<8;i++)if(i!=p&&M[i].size()<M[q].size())q=i;for(int i=1;i<8;i++)if(i!=p&&i!=q&&i!=(p^q)){r=i;break;}for(int i=1;i<8;i++)if(i!=p&&i!=q&&i!=(p^q)&&M[i].size()<M[r].size())r=i;
 int idx[8];for(int i=0;i<8;i++)idx[i]=((i&1)?p:0)^((i&2)?q:0)^((i&4)?r:0);
 M[p].each([&](int a){(M[q]&shift(M[p^q],a)).each([&](int b){(M[r]&shift(M[p^r],a)&shift(M[q^r],b)&shift(M[p^q^r],a^b)).each([&](int c){
 int vals[8]{};for(int i=0;i<8;i++)vals[idx[i]]=((i&1)?a:0)^((i&2)?b:0)^((i&4)?c:0);
 int out[8];copy(vals,vals+8,out);sort(out,out+8);int n=unique(out,out+8)-out;if(n<4)return;assert(n==4||n==8);
 Mat R=0;for(int j=0;j<8;j++){int t=1<<j;int v=tr[curH[0]][t]+2*tr[curH[1]][t]+4*tr[curH[2]][t];R|=Mat(vals[v])<<(8*j);}
 assert(matrank(R)==(n==4?2:3));if(n==4)rec.raw2.push_back(canon2(R));else rec.L.push_back(localMap(R,3));
 });});});
}
void prepAdd(){orb.push_back({1,0,0});orb.insert(orb.end(),orbit2.begin(),orbit2.end());orb.insert(orb.end(),orbit3.begin(),orbit3.end());assert(orb.size()==425);for(auto b:orb){auto v=expand(b);assert(v[0]==0);v.erase(v.begin());orbval.push_back(v);vector<uint8_t> K;for(int t=1;t<256;t++){bool yes=true;for(int x:b)if(tr[x][t]){yes=false;break;}if(yes)K.push_back(t);}kernelPts.push_back(K);}
 for(auto&[C,_]:records)AR[C];for(rowId=0;rowId<381;rowId++){prep(orbit3[rowId]);for(auto&[C,rec]:AR)analyzeAdd(C,rec);}u64 nr[4]{};for(auto&[C,rec]:AR){sort(rec.raw2.begin(),rec.raw2.end());rec.raw2.erase(unique(rec.raw2.begin(),rec.raw2.end()),rec.raw2.end());for(Mat R:rec.raw2)rec.L.push_back(localMap(R,2));vector<Mat>().swap(rec.raw2);for(int b=1;b<256;b++){bool yes=true;for(int x:C)if(tr[b][inv[x]]){yes=false;break;}if(!yes)continue;Mat R=0;for(int j=0;j<8;j++)if(tr[1][1<<j])R|=Mat(b)<<(8*j);rec.L.push_back(localMap(R,1));}for(auto x:rec.L)nr[x.rk]++;}
 fprintf(stderr,"local maps rank1 %llu rank2 %llu rank3 %llu\n",(unsigned long long)nr[1],(unsigned long long)nr[2],(unsigned long long)nr[3]);}
struct Inter {uint8_t dim[256]{};uint8_t l1[49],l2[16],n1=0,n2=0;};
vector<Inter> inter;
const Inter& intersect(int a,int b){return inter[a*425+b];}
void prepInter(){inter.resize(425*425);for(int a=0;a<425;a++)for(int b=0;b<425;b++){auto &I=inter[a*425+b];uint8_t cnt[256]{};for(int x:orbval[a])for(int y:orbval[b])cnt[mul[x][inv[y]]]++;for(int c=1;c<256;c++){int n=cnt[c];assert(n==0||n==1||n==3||n==7);int d=n==7?3:n==3?2:n;I.dim[c]=d;if(d)I.l1[I.n1++]=c;if(d>=2)I.l2[I.n2++]=c;}assert(I.n1<=49&&I.n2<=16);}}
struct AddLoc{Rec* rec=nullptr;int s=0;};
vector<AddLoc> locA[256];
void prepareA(int a){prepare(a);for(int p=2;p<256;p+=2){locA[p].clear();if(row[p].S.size()!=16)continue;locA[p].resize(row[p].reps.size());for(int j=1;j<(int)row[p].reps.size();j++){Key C;for(int s:row[p].S)C.push_back(s^row[p].reps[j]);sort(C.begin(),C.end());auto [key,d]=canon(C);locA[p][j]={&AR.at(key),d};}}}
// row Rq = c^{-1} Hq and im Rq = c*iq. Both row spaces normalized;
// image spaces normalized up to actual output scales. Sum rank >= rA+rB-iH-iU.
template<class F> void relativesA(const LM&A,const LM&B,int ds,F fun){int req=A.rk+B.rk-3;if(req<=0){for(int c=1;c<256;c++)fun(c);return;}auto &H=intersect(A.ro,B.ro),&U=intersect(A.io,B.io);int product=mul[ds][mul[B.is][inv[A.is]]];int threshold=req==3?2:1;auto ls=threshold==2?H.l2:H.l1;int n=threshold==2?H.n2:H.n1;for(int j=0;j<n;j++){int t=ls[j],c=inv[t],s=mul[product][c];if(H.dim[t]+U.dim[s]>=req)fun(c);}int uthreshold=req==1?1:2;auto us=uthreshold==2?U.l2:U.l1;int un=uthreshold==2?U.n2:U.n1;for(int j=0;j<un;j++){int s=us[j],c=mul[s][inv[product]],t=inv[c];if(H.dim[t]<threshold&&H.dim[t]+U.dim[s]>=req)fun(c);}}
struct CA{u64 lines=0,scalar=0,pairs=0,relative=0,kernel=0,rank=0,local=0,cross=0,leaves=0;};
void orientA(int a,int p,int q,CA&n,FILE*out){int z=p^q;auto &P=row[p],&Q=row[q],&L=row[z];assert(P.S.size()==16&&Q.S.size()==16&&L.S.size()==16);int rr[4],jj=0;for(int e=0;e<2;e++)for(int h=0;h<2;h++)rr[jj++]=mul[p^e][inv[q^h]];
 vector<int> gl[16];for(int g=0;g<256;g++)if(emod[g]==g&&Q.cls[g])gl[Q.cls[g]].push_back(g);
 struct G{int g,c[4];};
 for(int fi=1;fi<(int)P.reps.size();fi++){int f=P.reps[fi];auto pa=locA[p][fi];auto &ps=pa.rec->L;if(ps.empty())continue;
 for(int gj=1;gj<(int)Q.reps.size();gj++){auto qb=locA[q][gj];auto &qs=qb.rec->L;if(qs.empty())continue;G gs[4];int ng=0;uint8_t badA[256]{},badB[256]{};
 for(int g:gl[gj]){int hj=L.cls[f^g];if(!hj||locA[z][hj].rec->L.empty())continue;G v{g,{}};bool ok=true;for(int j=0;j<4;j++){int r=rr[j];v.c[j]=f^mul[r][g];if(!row[r].cls[v.c[j]]){ok=false;break;}}if(!ok)continue;n.scalar++;int flag=1<<ng;gs[ng++]=v;for(int s:L.S){badA[mul[f^g^s][inv[pa.s]]]|=flag;badB[mul[f^g^s][inv[qb.s]]]|=flag;}for(int j=0;j<4;j++)for(int s:row[rr[j]].S){badA[mul[v.c[j]^s][inv[pa.s]]]|=flag;badB[mul[mul[v.c[j]^s][inv[rr[j]]]][inv[qb.s]]]|=flag;}}
 if(!ng)continue;int ds=mul[qb.s][inv[pa.s]];for(auto&A:ps){Mat X=A.M;for(auto&B:qs){n.pairs++;relativesA(A,B,ds,[&](int t){n.relative++;auto &SA=slopes[A.si],&SB=slopes[B.si];int live=(1<<ng)-1;for(int u:kernelPts[B.ro]){live&=~badA[SA[mul[t][u]]];if(!live)return;}for(int u:kernelPts[A.ro]){live&=~badB[SB[mul[inv[t]][u]]];if(!live)return;}n.kernel++;Mat Y=scaleOut(conjugate(B.M,t),ds),T=X^Y;int r=matrank(T);if(!r||r>3||max({r,(int)A.rk,(int)B.rk})<3)return;n.rank++;for(int k=0;k<ng;k++)if(live>>k&1){auto &v=gs[k];if(!localOK(z,f^v.g,pa.s,T))continue;n.local++;bool pass=true;for(int j=0;j<4;j++)if(!crossOK(rr[j],v.c[j],pa.s,X,Y)){pass=false;break;}if(!pass)continue;n.cross++;n.leaves++;fprintf(out,"%d %d %d %d %d %llu %llu\n",a,p,q,f,v.g,(unsigned long long)scaleOut(X,pa.s),(unsigned long long)scaleOut(Y,pa.s));}});}}
 }
 }
}
vector<int> frobStabilizerA(int a){Key E={0,1,a,a^1};sort(E.begin(),E.end());Key Q=E;vector<int>K;for(int k=0;k<8;k++){for(int c:E)if(c&&scale(Q,c)==E){K.push_back(k);break;}for(int&x:Q)x=mul[x][x];sort(Q.begin(),Q.end());}return K;}
bool canonicalLineA(int p,int q,const vector<int>&K){Key v={p,q,p^q};Key w=v;for(int k=0;k<8;k++){if(find(K.begin(),K.end(),k)!=K.end()){Key f=w;for(int&x:f)x&=254;sort(f.begin(),f.end());if(f<v)return false;}for(int&x:w)x=mul[x][x];}return true;}
bool is16(int x){int y=x;for(int j=0;j<4;j++)y=mul[y][y];return y==x;}
void scanA(int a,int lo,int hi,const char*path){prepareA(a);auto K=frobStabilizerA(a);CA n;FILE*out=fopen(path,"w");assert(out);int tid=-1;for(int p=2;p<256;p+=2)for(int q=p+2;q<256;q+=2)if((p^q)>q){tid++;if(tid<lo||tid>=hi)continue;if(row[p].S.size()!=16||row[q].S.size()!=16||row[p^q].S.size()!=16||!canonicalLineA(p,q,K))continue;if(a==12||a==188){int v[]={p,q,p^q};vector<int> g;for(int x:v)if(!is16(x))g.push_back(x);if(g.empty())continue;assert(g.size()>=2);n.lines++;orientA(a,g[0],g[1],n,out);}else{n.lines++;orientA(a,p,q,n,out);}}assert(tid==2666);fclose(out);printf("ADD3_SUBFIELD %d %d %d lines %llu scalar %llu pairs %llu relatives %llu kernel %llu rank %llu local %llu cross %llu leaves %llu\n",a,lo,hi,(unsigned long long)n.lines,(unsigned long long)n.scalar,(unsigned long long)n.pairs,(unsigned long long)n.relative,(unsigned long long)n.kernel,(unsigned long long)n.rank,(unsigned long long)n.local,(unsigned long long)n.cross,(unsigned long long)n.leaves);fflush(stdout);}
int main(int argc,char**argv){init();for(int h=0;h<256;h++){int v=0;for(int j=0;j<8;j++)if(tr[h][1<<j])v|=1<<j;fromTrace[v]=h;}for(int x=0;x<256;x++)for(int j=0;j<8;j++)scal[x]|=Mat(mul[x][1<<j])<<(8*j);gen_cosets();prepOrbits();prepAdd();prepInter();if(argc==5)scanA(tops[atoi(argv[1])],atoi(argv[2]),atoi(argv[3]),argv[4]);else if(argc==3){for(int i=atoi(argv[1]);i<atoi(argv[2]);i++){char path[100];snprintf(path,sizeof(path),"add3-%d.wit",i);scanA(tops[i],0,2667,path);}}else return 2;}
