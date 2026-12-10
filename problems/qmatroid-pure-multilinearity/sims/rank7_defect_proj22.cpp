#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <map>
#include <set>
#include <vector>
#include <unordered_map>
#include <fstream>
#include <chrono>
using namespace std;
using u64=uint64_t;
struct Bits{
 array<u64,4> w{};
 void add(int i){w[i/64]|=1ull<<(i%64);}
 bool has(int i)const{return (w[i/64]>>(i%64))&1;}
 int size()const{return __builtin_popcountll(w[0])+__builtin_popcountll(w[1])+__builtin_popcountll(w[2])+__builtin_popcountll(w[3]);}
 Bits operator&(const Bits&b)const{return {{w[0]&b.w[0],w[1]&b.w[1],w[2]&b.w[2],w[3]&b.w[3]}};}
 Bits operator~()const{return {{~w[0],~w[1],~w[2],~w[3]}};}
 Bits& operator|=(const Bits&b){for(int i=0;i<4;i++)w[i]|=b.w[i];return *this;}
 template<class F> void each(F f)const{for(int j=0;j<4;j++)for(u64 q=w[j];q;q&=q-1)f(64*j+__builtin_ctzll(q));}
 bool operator<(const Bits&b)const{return w<b.w;}
};
Bits shift(Bits b,int x){
 static const u64 mask[]={0x5555555555555555ULL,0x3333333333333333ULL,0x0f0f0f0f0f0f0f0fULL,0x00ff00ff00ff00ffULL,0x0000ffff0000ffffULL,0x00000000ffffffffULL};
 for(int k=0;k<6;k++)if(x>>k&1)for(u64 &q:b.w)q=((q&mask[k])<<(1<<k))|((q&~mask[k])>>(1<<k));
 if(x&64){swap(b.w[0],b.w[1]);swap(b.w[2],b.w[3]);}if(x&128){swap(b.w[0],b.w[2]);swap(b.w[1],b.w[3]);}return b;
}
int mul[256][256],inv[256],tr[256][256];
int gf(int a,int b){int c=0;while(b){if(b&1)c^=a;b>>=1;a<<=1;if(a&256)a^=0x11b;}return c;}
int trace(int a){int r=0;for(int j=0;j<8;j++){r^=a;a=mul[a][a];}assert(r<2);return r;}
void init(){for(int a=0;a<256;a++)for(int b=0;b<256;b++){mul[a][b]=gf(a,b);if(mul[a][b]==1)inv[a]=b;}for(int a=1;a<256;a++)assert(inv[a]);for(int a=0;a<256;a++)for(int b=0;b<256;b++)tr[a][b]=trace(mul[a][b]);}
using Key=vector<int>;
Key space(int a,int b,int c){Key k={0,a,b,a^b,c,c^a,c^b,c^a^b};sort(k.begin(),k.end());return k;}
Key scale(const Key&k,int d){Key x;for(int a:k)x.push_back(mul[d][a]);sort(x.begin(),x.end());return x;}
pair<Key,int> canon(const Key&k){Key v(16,256);int d=0;for(int a:k)if(a){Key q=scale(k,inv[a]);if(q<v){v=q;d=a;}}return {v,d};}
vector<array<int,3>> row_reps(){set<Key> seen;vector<array<int,3>> out;for(int b=2;b<256;b+=2)for(int c=b+2;c<256;c+=2)if((b^c)>c){Key k=space(1,b,c);if(seen.count(k))continue;out.push_back({1,b,c});for(int d:k)if(d)seen.insert(scale(k,inv[d]));}assert(out.size()==381);return out;}
Key subspace(int a,int r){set<int>s;int E[]={0,1,a,a^1};for(int x:E)for(int y:E)s.insert(x^mul[r][y]);return {s.begin(),s.end()};}
using Mat=uint64_t;
Mat scal[256];int fromTrace[256];
int app(Mat R,int t){int y=0;while(t){int j=__builtin_ctz(t);y^=(R>>(8*j))&255;t&=t-1;}return y;}
Mat scaleOut(Mat R,int a){Mat z=0;for(int j=0;j<8;j++)z|=Mat(mul[(R>>(8*j))&255][a])<<(8*j);return z;}
Mat conjugate(Mat R,int c){Mat z=0;for(int j=0;j<8;j++)z|=Mat(mul[c][app(R,mul[inv[c]][1<<j])])<<(8*j);return z;}
int matrank(Mat R){int base[8]={},d=0;while(R){int x=R&255;R>>=8;while(x){int j=31-__builtin_clz(x);if(base[j])x^=base[j];else{base[j]=x;d++;break;}}}return d;}
using Bas=array<int,3>;
Bas basis(Key a){Bas ans{};int piv[8]{},n=0;for(int v:a){int x=v;while(x){int j=31-__builtin_clz(x);if(piv[j])x^=piv[j];else{piv[j]=x;assert(n<3);ans[n++]=v;break;}}}return ans;}
Key expand(Bas b){Key s{0};for(int v:b)if(v){int n=s.size();for(int j=0;j<n;j++)s.push_back(s[j]^v);}sort(s.begin(),s.end());return s;}
Bas rowbasis(Mat R){Key a;for(int i=0;i<8;i++){int v=0;for(int j=0;j<8;j++)if((R>>(8*j+i))&1)v|=1<<j;a.push_back(fromTrace[v]);}return basis(a);}
Bas imbasis(Mat R){Key a;for(int j=0;j<8;j++)a.push_back((R>>(8*j))&255);return basis(a);}
Mat canon2(Mat R){auto H=expand(rowbasis(R));Key best(4,256);Mat ans=~Mat(0);for(int h:H)if(h){Key S=scale(H,inv[h]);Mat A=conjugate(R,h);if(S<best){best=S;ans=A;}else if(S==best)ans=min(ans,A);}return ans;}
struct SpaceIndex{vector<Bas> b;unordered_map<uint64_t,int> ids;int get(Bas a){auto s=expand(a);uint64_t k=0;for(int x:s)k=k*256+x;auto it=ids.find(k);if(it!=ids.end())return it->second;int i=b.size();ids[k]=i;b.push_back(basis(s));return i;}};
SpaceIndex rows2,rows3,ims2,ims3;
struct Proj{Mat B;int d,ri,ii;};
struct Record{vector<pair<int,Mat>> two,three;vector<Proj> t2,t3;array<vector<Proj>,256> by3;};
Bas curH;

map<Key,Record> records;
int tops[]={2,6,8,12,24,32,46,188};
void gen_cosets(){for(int a:tops)for(int r=2;r<256;r+=2){auto S=subspace(a,r);if(S.size()!=16)continue;for(int c=1;c<256;c++){Key C;for(int s:S)C.push_back(s^c);sort(C.begin(),C.end());if(C[0]==0||C[0]!=c)continue;records[canon(C).first];}}}
Bits prod[8][256];
vector<int> V[8];
void prep(array<int,3>H){curH=H;for(int v=0;v<8;v++){V[v].clear();for(int x=0;x<256;x++)prod[v][x]={};}for(int t=1;t<256;t++){int v=tr[H[0]][t]+2*tr[H[1]][t]+4*tr[H[2]][t];if(!v)continue;V[v].push_back(t);for(int x=1;x<256;x++)prod[v][x].add(mul[x][t]);}}
void analyze(const Key&C,Record&rec){Bits M[8];for(int v=1;v<8;v++){Bits bad;for(int x:C)bad|=prod[v][x];M[v]=~bad;assert(M[v].has(0));}
 int p=1,q=2,r=4;for(int i=1;i<8;i++)if(M[i].size()<M[p].size())p=i;q=(p==1?2:1);for(int i=1;i<8;i++)if(i!=p&&M[i].size()<M[q].size())q=i;for(int i=1;i<8;i++)if(i!=p&&i!=q&&i!=(p^q)){r=i;break;}for(int i=1;i<8;i++)if(i!=p&&i!=q&&i!=(p^q)&&M[i].size()<M[r].size())r=i;
 int idx[8];for(int i=0;i<8;i++)idx[i]=((i&1)?p:0)^((i&2)?q:0)^((i&4)?r:0);
 M[p].each([&](int a){(M[q]&shift(M[p^q],a)).each([&](int b){(M[r]&shift(M[p^r],a)&shift(M[q^r],b)&shift(M[p^q^r],a^b)).each([&](int c){
 int vals[8]{};for(int i=0;i<8;i++)vals[idx[i]]=((i&1)?a:0)^((i&2)?b:0)^((i&4)?c:0);
 int out[8];copy(vals,vals+8,out);sort(out,out+8);int n=unique(out,out+8)-out;if(n<4)return;assert(n==4||n==8);
 unsigned char cnt[256]{};for(int v=1;v<8;v++)if(vals[v])for(int t:V[v])cnt[mul[vals[v]][inv[t]]]++;
 Mat R=0;for(int j=0;j<8;j++){int t=1<<j;int v=tr[curH[0]][t]+2*tr[curH[1]][t]+4*tr[curH[2]][t];R|=Mat(vals[v])<<(8*j);}assert(matrank(R)==(n==4?2:3));
 for(int x:C)assert(cnt[x]==0);
 if(n==4){Mat A=canon2(R);for(int d=1;d<256;d++)if(cnt[d]==3)rec.two.emplace_back(d,scaleOut(A,inv[d]));}
 else for(int d=1;d<256;d++)if(cnt[d]==7)rec.three.emplace_back(d,scaleOut(R,inv[d]));
 });});});}

Bits Z[256],Zi[256];
vector<Bits> cacheOut,cacheInv;
Bits supportMask(Bas h,Bas v,bool inverse){Bits c{{~1ull,~0ull,~0ull,~0ull}};for(int x:h)if(x)for(int y:v)if(y)c=c&(inverse?Zi[mul[x][y]]:Z[mul[x][y]]);return c;}
void prepRecords(){u64 n2=0,n3=0;for(auto&[C,rec]:records){sort(rec.two.begin(),rec.two.end());rec.two.erase(unique(rec.two.begin(),rec.two.end()),rec.two.end());sort(rec.three.begin(),rec.three.end());rec.three.erase(unique(rec.three.begin(),rec.three.end()),rec.three.end());for(auto [d,B]:rec.two){assert(matrank(B)==2&&matrank(B^scal[1])==6);rec.t2.push_back({B,d,rows2.get(rowbasis(B)),ims2.get(imbasis(B))});}for(auto [d,B]:rec.three){assert(matrank(B)==3&&matrank(B^scal[1])==5);Proj p{B,d,rows3.get(rowbasis(B)),ims3.get(imbasis(B))};rec.t3.push_back(p);rec.by3[d].push_back(p);}n2+=rec.t2.size();n3+=rec.t3.size();vector<pair<int,Mat>>().swap(rec.two);vector<pair<int,Mat>>().swap(rec.three);}
 fprintf(stderr,"local projections %llu %llu rows %zu %zu ims %zu %zu\n",(unsigned long long)n2,(unsigned long long)n3,rows2.b.size(),rows3.b.size(),ims2.b.size(),ims3.b.size());assert(rows2.b.size()<=43&&rows3.b.size()<=381);
 for(int h=0;h<256;h++)for(int t=1;t<256;t++){if(!tr[h][t])Z[h].add(t);if(!tr[h][inv[t]])Zi[h].add(t);}
 cacheOut.resize(rows2.b.size()*ims3.b.size());cacheInv.resize(rows3.b.size()*ims2.b.size());
 for(size_t h=0;h<rows2.b.size();h++)for(size_t v=0;v<ims3.b.size();v++)cacheOut[h*ims3.b.size()+v]=supportMask(rows2.b[h],ims3.b[v],false);
 for(size_t h=0;h<rows3.b.size();h++)for(size_t v=0;v<ims2.b.size();v++)cacheInv[h*ims2.b.size()+v]=supportMask(rows3.b[h],ims2.b[v],true);
}
struct Local {Record *rec=nullptr;int d=0;};
struct Row{vector<int>S,reps;int cls[256]{};vector<Local> loc;};
Row row[256];int emod[256];
void prepare(int a){int E[]={0,1,a,a^1};for(int x=0;x<256;x++){int y=x;for(int e:E)y=min(y,x^e);emod[x]=y;}
 for(int p=2;p<256;p++){auto&R=row[p];R.S=subspace(a,p);R.reps.clear();R.loc.clear();fill(R.cls,R.cls+256,-1);for(int x=0;x<256;x++)if(R.cls[x]<0){int k=R.reps.size();R.reps.push_back(x);for(int y:R.S)R.cls[x^y]=k;}
 R.loc.resize(R.reps.size());if(!(p&1)&&R.S.size()==16)for(int j=1;j<(int)R.reps.size();j++){Key C;for(int s:R.S)C.push_back(s^R.reps[j]);sort(C.begin(),C.end());auto [key,d]=canon(C);R.loc[j]={&records.at(key),d};}}
}
struct Counts{u64 lines=0,orients=0,scalar=0,primary=0,pairs=0,rel=0,local=0,cross=0,leaves=0;};
bool localOK(int p,int f,int d,Mat A){for(int s:row[p].S)if(matrank(A^scal[mul[f^s][inv[d]]])!=8)return false;return true;}
bool crossOK(int r,int f,int d,Mat A,Mat B){Mat H=A^scaleOut(B,r);for(int s:row[r].S)if(matrank(H^scal[mul[f^s][inv[d]]])!=8)return false;return true;}
void orient(int a,int p,int q,int mode,Counts&n,FILE*out){ // mode2: primary rank2; mode3: primary and secondary rank3, third rank2
 n.orients++;int z=p^q;auto &P=row[p],&Q=row[q],&L=row[z];assert(P.S.size()==16&&Q.S.size()==16);
 int ratios[3][4],kk=0;for(int e=0;e<2;e++)for(int h=0;h<2;h++){ratios[0][kk]=mul[p^e][inv[q^h]];ratios[1][kk]=mul[p^e][inv[z^h]];ratios[2][kk]=mul[q^e][inv[z^h]];kk++;}
 for(int fi=1;fi<(int)P.reps.size();fi++){int f=P.reps[fi];auto pa=P.loc[fi];auto &ps=mode==2?pa.rec->t2:pa.rec->t3;if(ps.empty())continue;
 for(int g=0;g<256;g++)if(emod[g]==g){int gj=Q.cls[g];if(!gj)continue;auto qb=Q.loc[gj];int c[4];bool ok=true;for(int j=0;j<4;j++){int r=ratios[0][j];c[j]=f^mul[r][g];if(!row[r].cls[c[j]]){ok=false;break;}}if(!ok)continue;n.scalar++;
 // Precompute allowed defect bytes from necessary scalar pair tests and third local coset.
 int good[256];fill(good,good+256,-1);int fz[256]{};
 for(auto &A:ps){n.primary++;int d=mul[pa.d][A.d];int delta=mul[d][inv[qb.d]];auto &qs=qb.rec->by3[delta];if(qs.empty())continue;
 if(good[d]<0){int h=f^g^d;bool pass=L.cls[h]!=0;for(int i=1;i<=2&&pass;i++)for(int r:ratios[i])if(!row[r].cls[(i==1?f:g)^mul[r][h]]){pass=false;break;}good[d]=pass;fz[d]=h;}if(!good[d])continue;
 for(auto &B:qs){n.pairs++;Bits possible;if(mode==2){possible=cacheOut[A.ri*ims3.b.size()+B.ii]&cacheInv[B.ri*ims2.b.size()+A.ii];}else{possible=supportMask(rows3.b[A.ri],ims3.b[B.ii],false)&supportMask(rows3.b[B.ri],ims3.b[A.ii],true);}possible.each([&](int t){n.rel++;assert(t);Mat Y=conjugate(B.B,t),Z=scal[1]^A.B^Y;assert(matrank(Z)==(mode==2?3:2));if(!localOK(z,fz[d],d,Z))return;n.local++;for(int j=0;j<4;j++)if(!crossOK(ratios[0][j],c[j],d,A.B,Y))return;n.cross++; // all seven planes; other pair bases are equivalent
 n.leaves++;fprintf(out,"%d %d %d %d %d %d %d %llu %llu\n",a,p,q,mode,f,g,d,(unsigned long long)A.B,(unsigned long long)Y);});
 }
 }
 }
 }
}
void scan(int a,int lo,int hi,const char*path){prepare(a);Counts n;FILE*out=fopen(path,"w");assert(out);int tid=-1;for(int p=2;p<256;p+=2)for(int q=p+2;q<256;q+=2)if((p^q)>q){tid++;if(tid<lo||tid>=hi)continue;int v[]={p,q,p^q};vector<int>g;for(int x:v)if(row[x].S.size()==16)g.push_back(x);if(g.size()<2)continue;n.lines++;for(int x:g){int y=g[0]==x?g[1]:g[0];orient(a,x,y,2,n,out);}if(g.size()==2)orient(a,g[0],g[1],3,n,out);}
 assert(tid==2666);fclose(out);printf("PROJ %d %d %d lines %llu orientations %llu scalar %llu primary %llu pairs %llu relatives %llu local %llu cross %llu leaves %llu\n",a,lo,hi,(unsigned long long)n.lines,(unsigned long long)n.orients,(unsigned long long)n.scalar,(unsigned long long)n.primary,(unsigned long long)n.pairs,(unsigned long long)n.rel,(unsigned long long)n.local,(unsigned long long)n.cross,(unsigned long long)n.leaves);fflush(stdout);}
int main(int argc,char**argv){init();for(int h=0;h<256;h++){int v=0;for(int j=0;j<8;j++)if(tr[h][1<<j])v|=1<<j;fromTrace[v]=h;}for(int x=0;x<256;x++)for(int j=0;j<8;j++)scal[x]|=Mat(mul[x][1<<j])<<(8*j);gen_cosets();auto H=row_reps();fprintf(stderr,"cosets %zu row_orbits %zu\n",records.size(),H.size());for(size_t i=0;i<H.size();i++){prep(H[i]);for(auto& [C,rec]:records)analyze(C,rec);}prepRecords();if(argc==5)scan(tops[atoi(argv[1])],atoi(argv[2]),atoi(argv[3]),argv[4]);else if(argc==3){for(int i=atoi(argv[1]);i<atoi(argv[2]);i++){char path[100];snprintf(path,sizeof(path),"proj-%d.wit",i);scan(tops[i],0,2667,path);}}else return 2;}
