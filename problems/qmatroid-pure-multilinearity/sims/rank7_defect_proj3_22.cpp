#define main previous_projection_main
#include "rank7_defect_proj22.cpp"
#undef main

// All local rank-three maps with a nonzero slope of fixed-space dimension >=2.
// A normalized map has defect 1. Its row 3-space is normalized by scalar
// conjugation; its image and two fixed 2-spaces are recorded by scalar orbit.
struct Orb {uint16_t i;uint8_t s;};
vector<Bas> orbit2,orbit3;
unordered_map<uint64_t,Orb> om2,om3;
uint64_t spkey(const Key& S){uint64_t k=0;for(int x:S)k=k*256+x;return k;}
void prepOrbits(){orbit3=row_reps();set<Key> seen;for(int b=2;b<256;b+=2){Key s={0,1,b,b^1};if(seen.count(s))continue;orbit2.push_back({1,b,0});for(int d:s)if(d)seen.insert(scale(s,inv[d]));}assert(orbit2.size()==43);
 auto make=[&](const vector<Bas>&bs,unordered_map<uint64_t,Orb>&mp){for(int i=0;i<(int)bs.size();i++){auto s=expand(bs[i]);for(int c=1;c<256;c++){auto k=spkey(scale(s,c));auto [it,neww]=mp.emplace(k,Orb{(uint16_t)i,(uint8_t)c});if(!neww)assert(it->second.i==i);}}};make(orbit2,om2);make(orbit3,om3);assert(om2.size()==10795&&om3.size()==97155);}
Orb imageOrb(Mat R){return om3.at(spkey(expand(imbasis(R))));}
// Left fixed space in trace coordinates: annihilator of im(I+B).
Bas leftFixed(Mat B){Mat H=B^scal[1];int piv[8]{};for(int j=0;j<8;j++){int x=(H>>(8*j))&255;while(x){int k=31-__builtin_clz(x);if(piv[k])x^=piv[k];else{piv[k]=x;break;}}}Bas b{};int n=0;for(int j=0;j<8;j++)if(!piv[j]){int x=1<<j;for(int k=0;k<8;k++)if(piv[k]&&(__builtin_popcount(piv[k]&x)&1))x^=1<<k;assert(n<3);b[n++]=fromTrace[x];}assert(n==2);return b;}
Mat square(Mat B){Mat C=0;for(int j=0;j<8;j++)C|=Mat(app(B,(B>>(8*j))&255))<<(8*j);return C;}
struct High{Mat B;uint16_t ri,ii;uint8_t is,fi,fs,li,ls,u,h,typ,w,code,flag;};
// fi/fs: right fixed 2-space orbit and scale; li/ls: left fixed 2-space.
// u,h encode B^2+B = u tensor Tr(h .); typ=0 projection, 1 or 2 nonprojection.
struct HRec{vector<pair<uint8_t,High>> projs;array<vector<High>,256> high;};
map<Key,HRec> HR;
int rowId;
void analyzeHigh(const Key&C,HRec&rec){Bits M[8];for(int v=1;v<8;v++){Bits bad;for(int x:C)bad|=prod[v][x];M[v]=~bad;assert(M[v].has(0));}
 int p=1,q=2,r=4;for(int i=1;i<8;i++)if(M[i].size()<M[p].size())p=i;q=(p==1?2:1);for(int i=1;i<8;i++)if(i!=p&&M[i].size()<M[q].size())q=i;for(int i=1;i<8;i++)if(i!=p&&i!=q&&i!=(p^q)){r=i;break;}for(int i=1;i<8;i++)if(i!=p&&i!=q&&i!=(p^q)&&M[i].size()<M[r].size())r=i;
 int idx[8];for(int i=0;i<8;i++)idx[i]=((i&1)?p:0)^((i&2)?q:0)^((i&4)?r:0);
 M[p].each([&](int a){(M[q]&shift(M[p^q],a)).each([&](int b){(M[r]&shift(M[p^r],a)&shift(M[q^r],b)&shift(M[p^q^r],a^b)).each([&](int c){
 if(!a||!b||a==b||!c||c==a||c==b||c==(a^b))return;int vals[8]{};for(int i=0;i<8;i++)vals[idx[i]]=((i&1)?a:0)^((i&2)?b:0)^((i&4)?c:0);
 uint8_t cnt[256]{},first[256]{},second[256]{};for(int v=1;v<8;v++)for(int t:V[v]){int d=mul[vals[v]][inv[t]];if(cnt[d]==0)first[d]=t;else if(cnt[d]==1)second[d]=t;cnt[d]++;}
 Mat R=0;for(int j=0;j<8;j++){int t=1<<j;int v=tr[curH[0]][t]+2*tr[curH[1]][t]+4*tr[curH[2]][t];R|=Mat(vals[v])<<(8*j);}assert(matrank(R)==3);for(int x:C)assert(cnt[x]==0);Orb im=imageOrb(R);
 for(int d=1;d<256;d++)if(cnt[d]>=3){Mat B=scaleOut(R,inv[d]);High recd{B,(uint16_t)rowId,im.i,(uint8_t)mul[im.s][inv[d]],0,0,0,0,0,0,0};
 if(cnt[d]==7){assert(matrank(B^scal[1])==5);rec.projs.push_back({(uint8_t)d,recd});}
 else {assert(cnt[d]==3&&matrank(B^scal[1])==6);Orb fi=om2.at(spkey(expand({first[d],second[d],0}))),li=om2.at(spkey(expand(leftFixed(B))));recd.fi=fi.i;recd.fs=fi.s;recd.li=li.i;recd.ls=li.s;Mat D=square(B)^B;assert(matrank(D)==1);recd.u=imbasis(D)[0];recd.h=rowbasis(D)[0];int v=app(B,recd.u);assert(v==0||v==recd.u);recd.typ=v?2:1;for(int j=0;j<8;j++){int w=(B>>(8*j))&255;if(app(B,w)!=w){recd.w=w;break;}}assert(recd.w);for(int v=1;v<8;v++)if(vals[v]==mul[d][recd.u])recd.code=v;for(int j=0;j<3;j++){int t=mul[recd.is][orbit3[recd.ii][j]];if(app(B,t)!=t)recd.flag|=1<<j;}assert(recd.code&&recd.flag);}
 rec.high[d].push_back(recd);}
 });});});}
struct Small{uint32_t off;uint8_t n;};
vector<uint8_t> lists;
Small s33[381][381];Bits b33[381][381],b23[43][381];
void masks(){for(int h=0;h<256;h++)for(int t=1;t<256;t++)if(!tr[h][t])Z[h].add(t);for(int i=0;i<381;i++)for(int j=0;j<381;j++){b33[i][j]=supportMask(orbit3[i],orbit3[j],false);Small s{(uint32_t)lists.size(),0};b33[i][j].each([&](int t){lists.push_back(t);s.n++;});s33[i][j]=s;}for(int i=0;i<43;i++)for(int j=0;j<381;j++)b23[i][j]=supportMask(orbit2[i],orbit3[j],false);}
struct L3{HRec *rec=nullptr;int s=0;};
vector<L3> loc3[256];
void prepare3(int a){ // base prepare() needs its original records; the keys are enough.
 prepare(a);for(int p=2;p<256;p+=2){loc3[p].clear();if(row[p].S.size()!=16)continue;loc3[p].resize(row[p].reps.size());for(int j=1;j<(int)row[p].reps.size();j++){Key C;for(int s:row[p].S)C.push_back(s^row[p].reps[j]);sort(C.begin(),C.end());auto [key,d]=canon(C);loc3[p][j]={&HR.at(key),d};}}}
struct C3{u64 lines=0,orients=0,scalar=0,primary=0,pairs=0,mask=0,rankok=0,local=0,cross=0,leaves=0;};
// Exact relative scalar filter when A is a rank-three projection and Y is rank-three.
// If AY=0 then rank(I+A+Y)<=3 iff for nonprojection Y, im(YA) lies in im(Y^2+Y).
// This is equivalent to im A annihilating the left fixed 2-space of Y. Dual for YA=0.
template<class F> void relatives3(const High&A,const High&B,F fn){Small l=s33[A.ri][B.ii];for(int j=0;j<l.n;j++){int c=mul[lists[l.off+j]][inv[B.is]];if(B.typ&&!b23[B.li][A.ii].has(mul[mul[B.ls][A.is]][inv[c]]))continue;fn(c);}l=s33[B.ri][A.ii];for(int j=0;j<l.n;j++){int c=mul[A.is][inv[lists[l.off+j]]];if(b33[A.ri][B.ii].has(mul[c][B.is]))continue;if(B.typ&&!b23[B.fi][A.ri].has(mul[c][B.fs]))continue;fn(c);}}
void orient3(int a,int p,int q,C3&n,FILE*out){n.orients++;int z=p^q;auto &P=row[p],&Q=row[q],&L=row[z];assert(P.S.size()==16&&Q.S.size()==16);
 int ratios[3][4],kk=0;for(int e=0;e<2;e++)for(int h=0;h<2;h++){ratios[0][kk]=mul[p^e][inv[q^h]];ratios[1][kk]=mul[p^e][inv[z^h]];ratios[2][kk]=mul[q^e][inv[z^h]];kk++;}
 for(int fi=1;fi<(int)P.reps.size();fi++){int f=P.reps[fi];auto pa=loc3[p][fi];auto &ps=pa.rec->projs;if(ps.empty())continue;
 for(int g=0;g<256;g++)if(emod[g]==g){int gj=Q.cls[g];if(!gj)continue;auto qb=loc3[q][gj];int c[4];bool ok=true;for(int j=0;j<4;j++){int r=ratios[0][j];c[j]=f^mul[r][g];if(!row[r].cls[c[j]]){ok=false;break;}}if(!ok)continue;n.scalar++;
 int good[256];fill(good,good+256,-1);int fz[256]{};
 for(auto &[dd,A]:ps){n.primary++;int d=mul[pa.s][dd];int delta=mul[d][inv[qb.s]];auto &qs=qb.rec->high[delta];if(qs.empty())continue;if(good[d]<0){int h=f^g^d;bool pass=L.cls[h]!=0;for(int i=1;i<=2&&pass;i++)for(int r:ratios[i])if(!row[r].cls[(i==1?f:g)^mul[r][h]]){pass=false;break;}good[d]=pass;fz[d]=h;}if(!good[d])continue;
 for(auto &B:qs){n.pairs++;relatives3(A,B,[&](int t){n.mask++;Mat Y=conjugate(B.B,t),T=scal[1]^A.B^Y;int rk=matrank(T);if(B.typ)assert(rk==3);if(rk!=3)return;n.rankok++;if(!localOK(z,fz[d],d,T))return;n.local++;for(int j=0;j<4;j++)if(!crossOK(ratios[0][j],c[j],d,A.B,Y))return;n.cross++;n.leaves++;fprintf(out,"%d %d %d %d %d %d %llu %llu\n",a,p,q,f,g,d,(unsigned long long)A.B,(unsigned long long)Y);});}
 }
 }
 }
}
void scan3(int a,int lo,int hi,const char*path){prepare3(a);C3 n;FILE*out=fopen(path,"w");assert(out);int tid=-1;for(int p=2;p<256;p+=2)for(int q=p+2;q<256;q+=2)if((p^q)>q){tid++;if(tid<lo||tid>=hi)continue;int v[]={p,q,p^q};vector<int>g;for(int x:v)if(row[x].S.size()==16)g.push_back(x);if(g.size()<2)continue;n.lines++;for(int x:g){int y=g[0]==x?g[1]:g[0];orient3(a,x,y,n,out);}}assert(tid==2666);fclose(out);printf("PROJ3 %d %d %d lines %llu orientations %llu scalar %llu primary %llu pairs %llu masks %llu rank %llu local %llu cross %llu leaves %llu\n",a,lo,hi,(unsigned long long)n.lines,(unsigned long long)n.orients,(unsigned long long)n.scalar,(unsigned long long)n.primary,(unsigned long long)n.pairs,(unsigned long long)n.mask,(unsigned long long)n.rankok,(unsigned long long)n.local,(unsigned long long)n.cross,(unsigned long long)n.leaves);fflush(stdout);}
#ifndef HIGH_NO_MAIN
int main(int argc,char**argv){init();for(int h=0;h<256;h++){int v=0;for(int j=0;j<8;j++)if(tr[h][1<<j])v|=1<<j;fromTrace[v]=h;}for(int x=0;x<256;x++)for(int j=0;j<8;j++)scal[x]|=Mat(mul[x][1<<j])<<(8*j);gen_cosets();for(auto&[C,_]:records)HR[C];prepOrbits();for(rowId=0;rowId<381;rowId++){prep(orbit3[rowId]);for(auto&[C,rec]:HR)analyzeHigh(C,rec);}u64 np=0,nh=0;for(auto&[C,rec]:HR){np+=rec.projs.size();for(auto&v:rec.high)nh+=v.size();}assert(np==235026&&nh==6989644);fprintf(stderr,"local high maps %llu projections %llu\n",(unsigned long long)nh,(unsigned long long)np);masks();if(argc==5)scan3(tops[atoi(argv[1])],atoi(argv[2]),atoi(argv[3]),argv[4]);else if(argc==3){for(int i=atoi(argv[1]);i<atoi(argv[2]);i++){char path[100];snprintf(path,sizeof(path),"proj3-%d.wit",i);scan3(tops[i],0,2667,path);}}else return 2;}

#endif
