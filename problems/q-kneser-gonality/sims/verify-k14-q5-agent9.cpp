// Exact quinary k=14 color certificate. Compile g++ -O3 -march=native -std=c++17 -fopenmp.
// Replay all 16 shards: OMP_NUM_THREADS=4 ./verify-q5 1000 0 SHARD 16
#include <bits/stdc++.h>
#include <omp.h>
using namespace std;using U=uint32_t;using U64=uint64_t;
const int N=78124,Q=78125;int logt[1<<21],expv[N],zech[N],c_log[5];
int addp(int a,int b){int z=0;for(int j=0;j<7;j++){z|=(((a&7)+(b&7))%5)<<(3*j);a>>=3;b>>=3;}return z;}
int mulx(int a,int poly){int t=a>>18,z=(a<<3)&((1<<21)-1);if(t){int b=poly;int w=0;for(int j=0;j<7;j++){w|=((5-(t*(b&7))%5)%5)<<(3*j);b>>=3;}z=addp(z,w);}return z;}
void initfield(){int poly=262146;fill(begin(logt),end(logt),-1);int z=1;for(int i=0;i<N;i++){assert(z&&logt[z]==-1);expv[i]=z;logt[z]=i;z=mulx(z,poly);}assert(z==1);for(int i=0;i<N;i++)zech[i]=logt[addp(expv[i],1)];for(int c=0;c<5;c++)c_log[c]=logt[c];assert(c_log[2]&1);cout<<"L modulus packed "<<poly<<endl;}
inline int lm(int a,int b){if((a|b)<0)return -1;int s=a+b;return s>=N?s-N:s;}
inline int la(int a,int b){if(a<0)return b;if(b<0)return a;if(a>b)swap(a,b);int t=zech[b-a];return lm(a,t);}
inline int ln(int a){if(a<0)return -1;int t=a+N/2;return t>=N?t-N:t;}
inline int ls(int a,int b){return la(a,ln(b));}
inline int li(int a){assert(a>=0);return a?N-a:0;}
struct F{int a=-1,b=-1;inline bool zero()const{return (a&b)<0;}bool operator==(const F&x)const{return a==x.a&&b==x.b;}bool operator!=(const F&x)const{return !(*this==x);}};
inline F fadd(F x,F y){return {la(x.a,y.a),la(x.b,y.b)};}
inline F fsub(F x,F y){return {ls(x.a,y.a),ls(x.b,y.b)};}
inline F fmul(F x,F y){return {la(lm(x.a,y.a),lm(c_log[2],lm(x.b,y.b))),la(lm(x.a,y.b),lm(x.b,y.a))};}
inline F fscale(F x,int c){return {lm(x.a,c_log[c]),lm(x.b,c_log[c])};}
inline F finv(F x){int n=ls(lm(x.a,x.a),lm(c_log[2],lm(x.b,x.b)));assert(n>=0);n=li(n);return {lm(x.a,n),lm(ln(x.b),n)};}
F fpow(F x,U64 n){F z{0,-1};while(n){if(n&1)z=fmul(z,x);n>>=1;if(n)x=fmul(x,x);}return z;}
int a3(int x){return ((x<<1)^((x&4)?11:0))&7;}
int b3(int x){for(int y=0;y<8;y++){bool ok=1;for(int j=0;j<3;j++)if(__builtin_parity(a3(1<<j)&y)!=__builtin_parity((1<<j)&x))ok=0;if(ok)return y;}abort();}
vector<array<int,16>> perms;vector<U> invmin(65536);vector<vector<pair<int,int>>> tocanon(65536);
U transform(U s,const array<int,16>&p){U z=0;while(s){int j=__builtin_ctz(s);s&=s-1;z|=1u<<p[j];}return z;}
void initgroup(){for(int r=0;r<7;r++)for(int shift=0;shift<16;shift++){array<int,16> p{};for(int j=0;j<16;j++){int t=j&7;for(int k=0;k<r;k++)t=b3(t);p[j]=(t|(j&8))^shift;}perms.push_back(p);}assert((set<array<int,16>>(perms.begin(),perms.end()).size()==112));for(U s=0;s<65536;s++)if(__builtin_popcount(s)<=7){U a=s;for(int j=0;j<112;j++)a=min(a,transform(s,perms[j]));invmin[s]=a;for(int j=0;j<112;j++)if(transform(s,perms[j])==a)tocanon[s].emplace_back(j,0);}}
F P[8],W[8][6][6];const int uv[6][2]={{1,0},{0,1},{1,1},{1,2},{1,3},{1,4}};
void makeP(U seed,int v0id){mt19937 rng(seed);F x{int(rng()%N),int(rng()%N)};P[1]=x;for(int j=0,i=1;j<6;j++){int h=b3(i);P[h]=fpow(P[i],25);i=h;}P[0]={c_log[(v0id+1)%5],c_log[(v0id/5+1)%5]};
if(seed==1000&&v0id==0){const int literal[8][2]={{1,1},{1090689,665827},{1049234,655514},{369865,787994},{606411,1061635},{919248,69892},{562260,1127489},{1183825,102465}};for(int i=0;i<8;i++){assert((P[i]==F{logt[literal[i][0]],logt[literal[i][1]]}));}}
for(int i=0;i<8;i++){assert(fpow(P[i],25)==P[b3(i)]);for(int a=0;a<6;a++)for(int b=0;b<6;b++){int c=(uv[a][0]*uv[b][1]-uv[a][1]*uv[b][0]+5)%5;W[i][a][b]=fscale(P[i],c);}}
}
inline bool det(F a[8][8],int n){for(int i=0;i<n;i++){int j=i;while(j<n&&a[j][i].zero())j++;if(j==n)return 0;if(j!=i)for(int k=i;k<n;k++)swap(a[i][k],a[j][k]);if(i==n-1)return 1;F z=finv(a[i][i]);for(int j=i+1;j<n;j++)if(!a[j][i].zero()){F f=fmul(z,a[j][i]);for(int k=i+1;k<n;k++)if(!a[i][k].zero())a[j][k]=fsub(a[j][k],fmul(f,a[i][k]));}}return 1;}
bool mds(){int count=0;for(U s=0;s<65536;s++)if(__builtin_popcount(s)==8){F a[8][8];int j=0;for(int c=0;c<16;c++)if(s>>c&1){for(int i=0;i<8;i++)a[i][j]=(c<8)?(i==c?F{0,-1}:F{}):P[i^(c-8)];j++;}if(!det(a,8))return 0;count++;}assert(count==12870);return 1;}
inline bool color(const array<uint8_t,16>&c){F a[8][8];for(int i=0;i<8;i++)for(int j=0;j<8;j++)a[i][j]=W[i^j][c[i]][c[8+j]];return det(a,8);}
void printP(U seed,int v){cout<<"SEED "<<seed<<" v0 "<<v<<" P";for(F p:P)cout<<" ("<<(p.a<0?0:expv[p.a])<<","<<(p.b<0?0:expv[p.b])<<")";cout<<endl;}
uint16_t moved[112][65536];
struct Stats{U64 orbit[7]={},part[7]={},tests[7]={},bad=0;void merge(const Stats&b){for(int k=0;k<7;k++){orbit[k]+=b.orbit[k];part[k]+=b.part[k];tests[k]+=b.tests[k];}bad+=b.bad;}};
struct Search{
U A;int cap;Stats stats;array<U,6>cells{};int runmode;
void test(int k){if(k<3||k>6)return; // All partitions contain A and are in least-element order after it.
array<U,6> ord=cells;sort(ord.begin()+1,ord.begin()+k);
int stabilizer=0;for(int j=0;j<k;j++){U a=ord[j];if(__builtin_popcount(a)!=cap||invmin[a]!=A)continue;for(auto[p,unused]:tocanon[a]){array<U,6>t{};t[0]=A;int n=1;for(int i=0;i<k;i++)if(i!=j)t[n++]=moved[p][ord[i]];sort(t.begin()+1,t.begin()+k);if(lexicographical_compare(t.begin()+1,t.begin()+k,ord.begin()+1,ord.begin()+k))return;if(equal(t.begin()+1,t.begin()+k,ord.begin()+1))stabilizer++;}}
assert(stabilizer&&112%stabilizer==0);stats.orbit[k]++;stats.part[k]+=112/stabilizer;
if(runmode==1)return;array<uint8_t,16>c{};for(int j=0;j<3;j++)for(U bits=ord[j];bits;bits&=bits-1)c[__builtin_ctz(bits)]=j;
int p[3]={3,4,5};do{for(int j=3;j<k;j++)for(U bits=ord[j];bits;bits&=bits-1)c[__builtin_ctz(bits)]=p[j-3];stats.tests[k]++;if(!color(c)){
#pragma omp critical
{cout<<"BAD A "<<A<<" color ";for(int x:c)cout<<x;cout<<endl;}
stats.bad++;}if(k==3)break;if(k==4&&p[1]<p[2])swap(p[1],p[2]); }while(next_permutation(p,p+3));
}
void rec(U rem,int k){if(!rem){test(k);return;}if(k==6)return;int n=__builtin_popcount(rem);if(n>(6-k)*cap)return;
U low=rem&-rem,other=rem^low;
for(U b=other;;b=(b-1)&other){U cell=b|low;int m=__builtin_popcount(cell);if(m<=cap&&(m<cap||invmin[cell]>=A)){cells[k]=cell;rec(rem^cell,k+1);}if(!b)break;}}
Stats go(U a,int mode){A=a;cap=__builtin_popcount(A);cells[0]=A;runmode=mode;rec(65535^A,1);return stats;}
};
int main(int argc,char**argv){initfield();initgroup();U seed=argc>1?atoi(argv[1]):1000;int mode=argc>2?atoi(argv[2]):0;int shard=argc>3?atoi(argv[3]):0,nshards=argc>4?atoi(argv[4]):16;int v0=argc>5?atoi(argv[5]):0;assert(mode>=0&&mode<=1&&shard>=0&&shard<nshards&&nshards<=246&&v0>=0&&v0<25);makeP(seed,v0);printP(seed,v0);assert(mds());cout<<"MDS PASS"<<endl;for(int p=0;p<112;p++)for(U m=1;m<65536;m++)moved[p][m]=moved[p][m&(m-1)]|(1u<<perms[p][__builtin_ctz(m)]);vector<U>anchors;for(U A=1;A<65536;A++){int s=__builtin_popcount(A);if(s>=3&&s<=7&&invmin[A]==A)anchors.push_back(A);}assert(anchors.size()==246);cout<<"anchors "<<anchors.size()<<" shard "<<shard<<"/"<<nshards<<endl;
vector<pair<U64,U>> work;for(U a:anchors){Search s;Stats t=s.go(a,1);U64 est=t.orbit[3]+3*t.orbit[4]+6*(t.orbit[5]+t.orbit[6]);work.emplace_back(est,a);}sort(work.rbegin(),work.rend());vector<U64>load(nshards);vector<U>jobs;for(auto[e,a]:work){int s=min_element(load.begin(),load.end())-load.begin();load[s]+=e;if(s==shard)jobs.push_back(a);}cout<<"jobs "<<jobs.size()<<endl;
Stats total;double t0=omp_get_wtime();
#pragma omp parallel for schedule(dynamic)
for(int i=0;i<(int)jobs.size();i++){Search s;Stats t=s.go(jobs[i],mode);
#pragma omp critical
{total.merge(t);cout<<"ANCHOR "<<jobs[i]<<" cap "<<__builtin_popcount(jobs[i])<<" orbit ";for(int k=3;k<=6;k++)cout<<t.orbit[k]<<",";cout<<" tests ";for(int k=3;k<=6;k++)cout<<t.tests[k]<<",";cout<<" bad "<<t.bad<<" elapsed "<<omp_get_wtime()-t0<<endl;}}
cout<<"TOTAL shard "<<shard<<"/"<<nshards<<" parts ";for(int k=3;k<=6;k++)cout<<total.part[k]<<",";cout<<" orbits ";for(int k=3;k<=6;k++)cout<<total.orbit[k]<<",";cout<<" tests ";for(int k=3;k<=6;k++)cout<<total.tests[k]<<",";cout<<" bad "<<total.bad<<" elapsed "<<omp_get_wtime()-t0<<endl;
if(mode==0){for(int k=3;k<=6;k++)assert(total.tests[k]==total.orbit[k]*(k==3?1:k==4?3:6));assert(total.bad==0);}
}
