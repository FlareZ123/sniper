// Exact additive rank <=3 axis gluing for binary AU(3,7), width eight.
// Standalone: C++17, no external libraries. Build with assertions enabled.
#include <algorithm>
#include <array>
#include <atomic>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <fstream>
#include <iostream>
#include <map>
#include <mutex>
#include <set>
#include <thread>
#include <unordered_map>
#include <vector>
using namespace std;
using U64=uint64_t;using Mat=U64;using Key=vector<int>;
struct Bits{
 array<U64,4> w{};
 void add(int i){w[i/64]|=1ull<<(i%64);}
 bool has(int i)const{return (w[i/64]>>(i%64))&1;}
 int size()const{return __builtin_popcountll(w[0])+__builtin_popcountll(w[1])+__builtin_popcountll(w[2])+__builtin_popcountll(w[3]);}
 Bits operator&(const Bits&b)const{return {{w[0]&b.w[0],w[1]&b.w[1],w[2]&b.w[2],w[3]&b.w[3]}};}
 Bits operator~()const{return {{~w[0],~w[1],~w[2],~w[3]}};}
 Bits& operator|=(const Bits&b){for(int i=0;i<4;i++)w[i]|=b.w[i];return *this;}
 template<class F> void each(F f)const{for(int j=0;j<4;j++)for(U64 q=w[j];q;q&=q-1)f(64*j+__builtin_ctzll(q));}
};
Bits shift(Bits b,int x){
 static const U64 mask[]={0x5555555555555555ULL,0x3333333333333333ULL,0x0f0f0f0f0f0f0f0fULL,0x00ff00ff00ff00ffULL,0x0000ffff0000ffffULL,0x00000000ffffffffULL};
 for(int k=0;k<6;k++)if(x>>k&1)for(U64 &q:b.w)q=((q&mask[k])<<(1<<k))|((q&~mask[k])>>(1<<k));
 if(x&64){swap(b.w[0],b.w[1]);swap(b.w[2],b.w[3]);}if(x&128){swap(b.w[0],b.w[2]);swap(b.w[1],b.w[3]);}return b;
}
int mul[256][256],inv[256],tr[256][256];Mat scalar[256];
int gf(int a,int b){int c=0;while(b){if(b&1)c^=a;b>>=1;a<<=1;if(a&256)a^=0x11b;}return c;}
int trace(int a){int r=0;for(int j=0;j<8;j++){r^=a;a=mul[a][a];}assert(r<2);return r;}
void init(){for(int a=0;a<256;a++)for(int b=0;b<256;b++){mul[a][b]=gf(a,b);if(mul[a][b]==1)inv[a]=b;}for(int a=1;a<256;a++)assert(inv[a]);for(int a=0;a<256;a++)for(int b=0;b<256;b++)tr[a][b]=trace(mul[a][b]);for(int a=0;a<256;a++)for(int j=0;j<8;j++)scalar[a]|=Mat(mul[a][1<<j])<<(8*j);}
int app(Mat R,int t){int y=0;while(t){int j=__builtin_ctz(t);y^=(R>>(8*j))&255;t&=t-1;}return y;}
Mat outscale(Mat R,int a){Mat z=0;for(int j=0;j<8;j++)z|=Mat(mul[a][(R>>(8*j))&255])<<(8*j);return z;}
Mat conj(Mat R,int c){Mat z=0;for(int j=0;j<8;j++)z|=Mat(mul[c][app(R,mul[inv[c]][1<<j])])<<(8*j);return z;}
int matrank(Mat R,int stop=8){int base[8]={},d=0;for(int j=0;j<8;j++){int x=(R>>(8*j))&255;while(x){int k=31-__builtin_clz(x);if(base[k])x^=base[k];else{base[k]=x;if(++d==stop)return d;break;}}}return d;}
bool rank13(Mat R){return R&&matrank(R,4)<=3;}
Key expand(const Key&basis){Key k{0};for(int a:basis){int n=k.size();for(int j=0;j<n;j++)k.push_back(k[j]^a);}sort(k.begin(),k.end());return k;}
Key scale(const Key&k,int d){Key x;for(int a:k)x.push_back(mul[d][a]);sort(x.begin(),x.end());return x;}
pair<Key,int> canon(const Key&k){Key v;int d=0;for(int a:k)if(a){Key q=scale(k,inv[a]);if(!d||q<v){v=q;d=a;}}return {v,d};}
Key subspace(int a,int r){set<int>s;int E[]={0,1,a,a^1};for(int x:E)for(int y:E)s.insert(x^mul[r][y]);return {s.begin(),s.end()};}
U64 pack(const Key&k){U64 z=0;for(int x:k)z=(z<<8)|x;return z;}
struct Space{uint16_t orbit;uint8_t factor;};
struct Rep{Key basis,space;int r;};
vector<Rep> reps;unordered_map<U64,Space> space_ids;
void addrep(const Key&basis,set<Key>&seen){auto S=expand(basis);if(seen.count(S))return;int i=reps.size();reps.push_back({basis,S,(int)basis.size()});for(int d:S)if(d)seen.insert(scale(S,inv[d]));for(int c=1;c<256;c++){auto [it,fresh]=space_ids.emplace(pack(scale(S,c)),Space{(uint16_t)i,(uint8_t)c});assert(fresh||it->second.orbit==i);}}
void make_spaces(){set<Key> seen;addrep({1},seen);assert(reps.size()==1);seen.clear();for(int b=2;b<256;b+=2)addrep({1,b},seen);assert(reps.size()==44);seen.clear();for(int b=2;b<256;b+=2)for(int c=b+2;c<256;c+=2)if((b^c)>c)addrep({1,b,c},seen);assert(reps.size()==425);assert(space_ids.size()==255+10795+97155);}
struct Entry{Mat R;uint32_t id;uint16_t h,u;uint8_t factor,r;};
struct Record{vector<Entry> maps;vector<Mat> actual;};
map<Key,Record> records;vector<Mat> distinct;unordered_map<Mat,uint32_t> mapids;vector<array<Mat,256>> conjugates;
int tops[]={2,6,8,12,24,32,46,188};
void gen_cosets(){for(int a:tops)for(int p=2;p<256;p+=2){auto S=subspace(a,p);if(S.size()!=16)continue;for(int c=1;c<256;c++){Key C;for(int s:S)C.push_back(s^c);sort(C.begin(),C.end());if(C[0]==c&&c)records[canon(C).first];}}assert(records.size()==3501);}
Bits prod[8][256];int curRow;
void prep(int hi){curRow=hi;auto &H=reps[hi];memset(prod,0,sizeof prod);for(int t=1;t<256;t++){int v=0;for(int j=0;j<H.r;j++)v|=tr[H.basis[j]][t]<<j;if(!v)continue;for(int x=1;x<256;x++)prod[v][x].add(mul[x][t]);}}
U64 localcounts[4]{};
void emit(Record&rec,const int*vals){auto &H=reps[curRow];Mat R=0;for(int j=0;j<8;j++){int t=1<<j,v=0;for(int i=0;i<H.r;i++)v|=tr[H.basis[i]][t]<<i;R|=Mat(vals[v])<<(8*j);}assert(matrank(R)==H.r);Key U(vals,vals+(1<<H.r));sort(U.begin(),U.end());auto si=space_ids.at(pack(U));auto [it,fresh]=mapids.emplace(R,distinct.size());if(fresh)distinct.push_back(R);rec.maps.push_back({R,it->second,(uint16_t)curRow,si.orbit,si.factor,(uint8_t)H.r});localcounts[H.r]++;}
void analyze(const Key&C,Record&rec){int rnk=reps[curRow].r,N=1<<rnk;Bits M[8];for(int v=1;v<N;v++){Bits bad;for(int x:C)bad|=prod[v][x];M[v]=~bad;assert(M[v].has(0));}
 if(rnk==1){M[1].each([&](int a){if(a){int vals[]={0,a};emit(rec,vals);}});return;}
 int p=1,q=2,r=4;for(int i=1;i<N;i++)if(M[i].size()<M[p].size())p=i;q=(p==1?2:1);for(int i=1;i<N;i++)if(i!=p&&M[i].size()<M[q].size())q=i;
 if(rnk==2){M[p].each([&](int a){if(!a)return;(M[q]&shift(M[p^q],a)).each([&](int b){if(!b||a==b)return;int vals[4]{};vals[p]=a;vals[q]=b;vals[p^q]=a^b;emit(rec,vals);});});return;}
 for(int i=1;i<8;i++)if(i!=p&&i!=q&&i!=(p^q)){r=i;break;}for(int i=1;i<8;i++)if(i!=p&&i!=q&&i!=(p^q)&&M[i].size()<M[r].size())r=i;
 int idx[8];for(int i=0;i<8;i++)idx[i]=((i&1)?p:0)^((i&2)?q:0)^((i&4)?r:0);
 M[p].each([&](int a){if(!a)return;(M[q]&shift(M[p^q],a)).each([&](int b){if(!b||a==b)return;(M[r]&shift(M[p^r],a)&shift(M[q^r],b)&shift(M[p^q^r],a^b)).each([&](int c){if(!c||c==a||c==b||c==(a^b))return;int vals[8]{};for(int i=0;i<8;i++)vals[idx[i]]=((i&1)?a:0)^((i&2)?b:0)^((i&4)?c:0);emit(rec,vals);});});});}
void make_local(){gen_cosets();auto start=chrono::steady_clock::now();for(int i=0;i<(int)reps.size();i++){prep(i);for(auto&[C,rec]:records)analyze(C,rec);}fprintf(stderr,"LOCAL rank1 %llu rank2 %llu rank3 %llu distinct %zu time %.1f\n",(unsigned long long)localcounts[1],(unsigned long long)localcounts[2],(unsigned long long)localcounts[3],distinct.size(),chrono::duration<double>(chrono::steady_clock::now()-start).count());fflush(stderr);
 conjugates.resize(distinct.size());atomic<size_t> next{0};vector<thread> threads;for(int k=0;k<4;k++)threads.emplace_back([&](){for(;;){size_t i=next.fetch_add(1);if(i>=distinct.size())break;for(int c=1;c<256;c++)conjugates[i][c]=conj(distinct[i],c);}});for(auto &t:threads)t.join();
 vector<Record*> recs;for(auto&[C,rec]:records)recs.push_back(&rec);next=0;threads.clear();for(int k=0;k<4;k++)threads.emplace_back([&](){for(;;){size_t i=next.fetch_add(1);if(i>=recs.size())break;auto &rec=*recs[i];rec.actual.reserve(rec.maps.size()*255);for(auto &e:rec.maps)rec.actual.insert(rec.actual.end(),conjugates[e.id].begin()+1,conjugates[e.id].end());sort(rec.actual.begin(),rec.actual.end());rec.actual.erase(unique(rec.actual.begin(),rec.actual.end()),rec.actual.end());}});for(auto&t:threads)t.join();U64 total=0;for(auto&[C,rec]:records)total+=rec.actual.size();fprintf(stderr,"LOCAL actual %llu time %.1f\n",(unsigned long long)total,chrono::duration<double>(chrono::steady_clock::now()-start).count());fflush(stderr);}
struct Overlap{Bits ge[4],eq[4];int ng[4]{},ne[4]{};};vector<Overlap> overlap;
void make_overlap(){overlap.resize(reps.size()*reps.size());for(int i=0;i<(int)reps.size();i++)for(int j=0;j<(int)reps.size();j++){auto &O=overlap[i*425+j];unsigned char cnt[256]{};for(int a:reps[i].space)if(a)for(int b:reps[j].space)if(b)cnt[mul[a][inv[b]]]++;for(int c=1;c<256;c++){int n=cnt[c],r=n==0?0:n==1?1:n==3?2:3;assert(n==0||n==1||n==3||n==7);O.eq[r].add(c);for(int k=0;k<=r;k++)O.ge[k].add(c);}for(int k=0;k<4;k++){O.ng[k]=O.ge[k].size();O.ne[k]=O.eq[k].size();}}}
// All relative c such that rA+rB - dim(intersection images) -
// dim(intersection rows) <= 3. Partition by exact row intersection,
// except that row>=k is the final case; hence no duplicate c.
template<class F> void relative(const Entry&A,const Entry&B,int lambda,F test){int k=A.r+B.r-3;if(k<=0){for(int t=1;t<256;t++)test(t);return;}int mu=mul[mul[lambda][B.factor]][inv[A.factor]],mi=inv[mu];const auto &H=overlap[A.h*425+B.h],&U=overlap[A.u*425+B.u];
 H.ge[k].each([&](int v){test(inv[v]);});for(int j=0;j<k;j++){int i=k-j;if(!H.ne[j]||!U.ng[i])continue;if(H.ne[j]<U.ng[i])H.eq[j].each([&](int v){int t=inv[v];if(U.ge[i].has(mul[mu][t]))test(t);});else U.ge[i].each([&](int v){int t=mul[v][mi];if(H.eq[j].has(inv[t]))test(t);});}}
struct Local{const Record* rec=nullptr;int factor=0;};
struct Row{vector<int>S,reps;int cls[256]{};vector<Local> loc;};
struct Counts{U64 lines=0,groups=0,scalar=0,pairs=0,relative=0,rankok=0,local=0,cross=0,leaves=0;};
mutex logmutex;
struct Context{int a;Row row[256];int emod[256];vector<int> stabilizer;
 explicit Context(int top):a(top){int E[]={0,1,a,a^1};for(int x=0;x<256;x++){int y=x;for(int e:E)y=min(y,x^e);emod[x]=y;}auto ek=canon(expand({1,a})).first;int aa=a;for(int i=0;i<8;i++){if(canon(expand({1,aa})).first==ek)stabilizer.push_back(i);aa=mul[aa][aa];}
  for(int p=2;p<256;p++){auto&R=row[p];R.S=subspace(a,p);fill(R.cls,R.cls+256,-1);for(int x=0;x<256;x++)if(R.cls[x]<0){int k=R.reps.size();R.reps.push_back(x);for(int y:R.S)R.cls[x^y]=k;}R.loc.resize(R.reps.size());if(!(p&1)&&R.S.size()==16)for(int j=1;j<(int)R.reps.size();j++){Key C;for(int s:R.S)C.push_back(s^R.reps[j]);sort(C.begin(),C.end());auto [key,d]=canon(C);R.loc[j]={&records.at(key),d};}}}
 bool canonical(int p,int q){array<int,3> v{p,q,p^q};for(int k:stabilizer){array<int,3>w=v;for(int j=0;j<k;j++)for(int &x:w)x=mul[x][x];for(int &x:w)x&=~1;sort(w.begin(),w.end());if(w<v)return false;}return true;}
 bool crossOK(int r,int f,int alpha,Mat H){for(int s:row[r].S)if(matrank(H^scalar[mul[f^s][inv[alpha]]])!=8)return false;return true;}
 struct Lift{int g,h,c[4];Local z;};
 void prefix(int p,int q,Counts&n,FILE*out){int z=p^q;auto &P=row[p],&Q=row[q],&Z=row[z];assert(P.S.size()==16&&Q.S.size()==16&&Z.S.size()==16);int rr[4],k=0;for(int e=0;e<2;e++)for(int h=0;h<2;h++)rr[k++]=mul[p^e][inv[q^h]];
 for(int fi=1;fi<(int)P.reps.size();fi++){int f=P.reps[fi];Local pa=P.loc[fi];if(pa.rec->maps.empty())continue;for(int gi=1;gi<(int)Q.reps.size();gi++){Local qb=Q.loc[gi];if(qb.rec->maps.empty())continue;vector<Lift> lifts;for(int s:Q.S){int g=Q.reps[gi]^s;if(emod[g]!=g)continue;int h=f^g;if(!Z.cls[h])continue;Lift L{g,h,{},Z.loc[Z.cls[h]]};if(L.z.rec->maps.empty())continue;bool ok=true;for(int j=0;j<4;j++){L.c[j]=f^mul[rr[j]][g];if(!row[rr[j]].cls[L.c[j]]){ok=false;break;}}if(ok)lifts.push_back(L);}if(lifts.empty())continue;n.groups++;n.scalar+=lifts.size();int lambda=mul[qb.factor][inv[pa.factor]];
 for(auto&A:pa.rec->maps)for(auto&B:qb.rec->maps){n.pairs++;relative(A,B,lambda,[&](int t){n.relative++;Mat Y=outscale(conjugates[B.id][t],lambda),T=A.R^Y;if(!rank13(T))return;n.rankok++;for(auto &L:lifts){Mat ZZ=outscale(T,mul[pa.factor][inv[L.z.factor]]);if(!binary_search(L.z.rec->actual.begin(),L.z.rec->actual.end(),ZZ))continue;n.local++;bool pass=true;for(int j=0;j<4;j++)if(!crossOK(rr[j],L.c[j],pa.factor,A.R^outscale(Y,rr[j]))){pass=false;break;}if(!pass)continue;n.cross++;n.leaves++;fprintf(out,"%d %d %d %d %d %llu %llu\n",a,p,q,f,L.g,(unsigned long long)outscale(A.R,pa.factor),(unsigned long long)outscale(Y,pa.factor));}});}
 }}
 }
 void scan(int lo,int hi,const char*path){Counts n;FILE*out=fopen(path,"w");assert(out);int tid=-1;auto start=chrono::steady_clock::now();for(int p=2;p<256;p+=2)for(int q=p+2;q<256;q+=2)if((p^q)>q){tid++;if(tid<lo||tid>=hi||row[p].S.size()!=16||row[q].S.size()!=16||row[p^q].S.size()!=16||!canonical(p,q))continue;n.lines++;prefix(p,q,n,out);if(n.lines%100==0){lock_guard<mutex> l(logmutex);fprintf(stderr,"a=%d line=%d count=%llu time=%.1f pairs=%llu rel=%llu local=%llu cross=%llu\n",a,tid,(unsigned long long)n.lines,chrono::duration<double>(chrono::steady_clock::now()-start).count(),(unsigned long long)n.pairs,(unsigned long long)n.relative,(unsigned long long)n.local,(unsigned long long)n.cross);fflush(stderr);}}
 assert(tid==2666);fclose(out);lock_guard<mutex> l(logmutex);printf("ADD3 %d %d %d lines %llu groups %llu scalar %llu pairs %llu relatives %llu rank %llu local %llu cross %llu leaves %llu\n",a,lo,hi,(unsigned long long)n.lines,(unsigned long long)n.groups,(unsigned long long)n.scalar,(unsigned long long)n.pairs,(unsigned long long)n.relative,(unsigned long long)n.rankok,(unsigned long long)n.local,(unsigned long long)n.cross,(unsigned long long)n.leaves);fflush(stdout);}
};
struct Witness{int a,p,q,f,g;Mat A,B;bool operator<(const Witness&b)const{return tie(a,p,q,f,g,A,B)<tie(b.a,b.p,b.q,b.f,b.g,b.A,b.B);}};
struct ExtCount{U64 inputs=0,spaces=0,scalar=0,candidates=0,rankok=0,leaves=0;};
struct Plane{int i,j,r,c;};
void extend_one(Context&ctx,const Witness&w,ExtCount&n,FILE*out){n.inputs++;auto T=expand({1,w.p,w.q});bool used[256]{};for(int x:T)used[x]=true;for(int z0=2;z0<256;z0+=2){if(used[z0])continue;int z=0;for(int x:T){int y=x^z0;used[y]=true;if(!(y&1)&&ctx.row[y].S.size()==16&&(!z||y<z))z=y;}assert(z);n.spaces++;int v[16],f[16];Mat R[16];for(int i=0;i<16;i++){v[i]=((i&1)?1:0)^((i&2)?w.p:0)^((i&4)?w.q:0)^((i&8)?z:0);f[i]=((i&2)?w.f:0)^((i&4)?w.g:0);R[i]=((i&2)?w.A:0)^((i&4)?w.B:0);}vector<Plane> planes;for(int i=1;i<16;i++)for(int j=i+1;j<16;j++)if((i^j)>j&&(i>=8||j>=8)){int r=mul[v[i]][inv[v[j]]];planes.push_back({i,j,r,0});}assert(planes.size()==28);
 for(int h=0;h<256;h++)if(ctx.emod[h]==h&&ctx.row[z].cls[h]){auto L=ctx.row[z].loc[ctx.row[z].cls[h]];if(L.rec->actual.empty())continue;bool good=true;for(auto &pl:planes){int x=f[pl.i]^((pl.i&8)?h:0),y=f[pl.j]^((pl.j&8)?h:0);pl.c=x^mul[pl.r][y];if(!ctx.row[pl.r].cls[pl.c]){good=false;break;}}if(!good)continue;n.scalar++;
 for(Mat C0:L.rec->actual){n.candidates++;Mat C=outscale(C0,L.factor);if(!rank13(C^w.A)||!rank13(C^w.B)||!rank13(C^w.A^w.B))continue;n.rankok++;bool pass=true;for(auto &pl:planes){Mat X=R[pl.i]^((pl.i&8)?C:0),Y=R[pl.j]^((pl.j&8)?C:0);if(!ctx.crossOK(pl.r,pl.c,1,X^outscale(Y,pl.r))){pass=false;break;}}if(pass){n.leaves++;fprintf(out,"%d %d %d %d %d %d %d %llu %llu %llu\n",w.a,w.p,w.q,z,w.f,w.g,h,(unsigned long long)w.A,(unsigned long long)w.B,(unsigned long long)C);fflush(out);}}
 }
 }}
int main(int argc,char**argv){if(argc<2)return 2;init();make_spaces();make_local();if(string(argv[1])=="extend"){if(argc!=4)return 2;ifstream in(argv[2]);assert(in);set<Witness> ws;Witness w;while(in>>w.a>>w.p>>w.q>>w.f>>w.g>>w.A>>w.B)ws.insert(w);assert(in.eof());FILE*out=fopen(argv[3],"w");assert(out);ExtCount n;for(auto&w:ws){Context ctx(w.a);extend_one(ctx,w,n,out);}fclose(out);printf("EXTEND3 inputs %llu spaces %llu scalar %llu candidates %llu rank %llu leaves %llu\n",(unsigned long long)n.inputs,(unsigned long long)n.spaces,(unsigned long long)n.scalar,(unsigned long long)n.candidates,(unsigned long long)n.rankok,(unsigned long long)n.leaves);return 0;}
 make_overlap();if(argc==5){Context ctx(tops[atoi(argv[1])]);ctx.scan(atoi(argv[2]),atoi(argv[3]),argv[4]);return 0;}if(argc==3){int lo=atoi(argv[1]),hi=atoi(argv[2]);assert(lo>=0&&hi<=8&&lo<hi);atomic<int> next{lo};vector<thread> threads;for(int k=0;k<min(4,hi-lo);k++)threads.emplace_back([&](){for(;;){int i=next.fetch_add(1);if(i>=hi)break;Context ctx(tops[i]);char path[100];snprintf(path,sizeof(path),"add3-%d.wit",i);ctx.scan(0,2667,path);}});for(auto&t:threads)t.join();return 0;}return 2;}
