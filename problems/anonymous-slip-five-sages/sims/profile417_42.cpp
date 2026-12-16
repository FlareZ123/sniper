// Exact scalar relaxation of five-sages histogram profile 417.
// Build: g++ -O3 -std=c++17 profile417_42.cpp -o profile417_42
// Input: pack16.txt produced by repository sims/pack30.cpp, k=16.
// Run: ./profile417_42 pack16.txt START END (half-open orbit index range).
#include <array>
#include <vector>
#include <algorithm>
#include <set>
#include <fstream>
#include <iostream>
#include <cassert>
#include <cstdint>
using namespace std;
using U=__uint128_t;
U rows[100],view[120]; int sv[120][5],vs[100][6];
vector<array<int,5>> P; vector<array<int,3>> V;
constexpr U ALLV=(U(1)<<100)-1;
int pc(U x){return __builtin_popcountll(uint64_t(x))+__builtin_popcountll(uint64_t(x>>64));}
int lo(U x){assert(x);return uint64_t(x)?__builtin_ctzll(uint64_t(x)):64+__builtin_ctzll(uint64_t(x>>64));}
void setup(){
 array<int,5> p{0,1,2,3,4};set<array<int,3>> zz;
 do{P.push_back(p);for(int i=0;i<5;i++)zz.insert({i?p[i-1]:-1,p[i],i<4?p[i+1]:-1});}while(next_permutation(p.begin(),p.end()));
 V.assign(zz.begin(),zz.end());assert(P.size()==120&&V.size()==100);
 for(int s=0;s<120;s++)for(int i=0;i<5;i++){auto q=P[s];array<int,3> v{i?q[i-1]:-1,q[i],i<4?q[i+1]:-1};int j=lower_bound(V.begin(),V.end(),v)-V.begin();rows[j]|=U(1)<<s;view[s]|=U(1)<<j;sv[s][i]=j;}
 for(int v=0;v<100;v++){assert(pc(rows[v])==6);int i=0;for(U r=rows[v];r;r&=r-1)vs[v][i++]=lo(r);}
}
constexpr int cap[4]={2,2,3,3}, cnt[4]={21,26,41,32};
struct Search{
 int block[100],bit[100],h[120],mask[120][16],bc[120],bs[120][5],mn[120],mx[120];
 unsigned d[16];uint64_t nodes=0,leaves=0;
 void init(const array<int,16>& p){
  fill(block,block+100,-1);fill(bit,bit+100,-1);
  for(int i=0;i<16;i++)for(int j=0;j<5;j++){int v=sv[p[i]][j];assert(block[v]==-1);block[v]=i;bit[v]=j;}
  for(int s=0;s<120;s++){fill(mask[s],mask[s]+16,0);bc[s]=0;for(int v:sv[s])if(block[v]>=0){int i=block[v];if(!mask[s][i])bs[s][bc[s]++]=i;mask[s][i]|=1<<bit[v];}}
 }
 pair<int,int> bounds(int s){
  int a=h[s],b=a;for(int k=0;k<bc[s];k++){int i=bs[s][k];unsigned z=d[i]&mask[s][i];a+=(z==d[i]);b+=(z!=0);}return {a,b};
 }
 // Intersect a row count with [L,R]. Exact extremal forcing only.
 int force(int s,int L,int R){
  auto [a,b]=bounds(s);if(a>R||b<L||L>R)return -1;int change=0;
  for(int k=0;k<bc[s];k++){int i=bs[s][k];unsigned old=d[i],z=old&mask[s][i];if(z&&z!=old){if(a==R)d[i]&=~z;if(b==L)d[i]&=z;if(!d[i])return -1;change|=(d[i]!=old);}}
  return change;
 }
 int start(U H1){
  fill(d,d+16,31);for(int s=0;s<120;s++){h[s]=pc(view[s]&H1);if(h[s]>3)return 1;}
  for(int s=0;s<120;s++)if(h[s]==3)for(int k=0;k<bc[s];k++){int i=bs[s][k];d[i]&=~mask[s][i];if(!d[i])return 2;}return 0;
 }
 // All bounds mn/mx are taken from the start-of-pass domains. Shrinking
 // domains only strengthens them, so using these bounds through a pass is safe.
 int hall(const int* S,int n,const int* quota){
  int change=0;
  for(int l=0;l<4;l++)for(int r=l;r<4;r++){
   if(l==0&&r==3)continue;int f=0,c=0;for(int j=l;j<=r;j++)c+=quota[j];
   for(int i=0;i<n;i++){int s=S[i];f+=(mn[s]>=l&&mx[s]<=r);}
   if(f>c)return -1;
   if(f==c)for(int i=0;i<n;i++){int s=S[i];if(mn[s]>=l&&mx[s]<=r)continue;int L=mn[s],R=mx[s];if(L>=l&&L<=r)L=r+1;if(R>=l&&R<=r)R=l-1;if(L!=mn[s]||R!=mx[s]){int z=force(s,L,R);if(z<0)return -1;change|=z;}}
  }
  return change;
 }
 int propagate(){
  int S[120];for(int s=0;s<120;s++)S[s]=s;
  for(;;){for(int s=0;s<120;s++){auto[a,b]=bounds(s);mn[s]=a;mx[s]=min(3,b);if(mn[s]>mx[s])return 3;}
   int change=hall(S,120,cnt);if(change<0)return 4;
   for(int v=0;v<100;v++){int z=hall(vs[v],6,cap);if(z<0)return 5;change|=z;}
   if(!change)return 0;
  }
 }
 void dfs(){
  nodes++;if(propagate())return;
  int bi=-1,k=6;for(int i=0;i<16;i++){int n=__builtin_popcount(d[i]);if(n>1&&n<k){bi=i;k=n;}}
  if(bi<0){leaves++;return;}
  unsigned save[16];copy(d,d+16,save);unsigned cand=save[bi];
  while(cand){unsigned b=cand&(-cand);cand-=b;copy(save,save+16,d);d[bi]=b;dfs();}copy(save,save+16,d);
 }
};
int main(int argc,char**argv){
 if(argc!=4)return 2;setup();ifstream in(argv[1]);assert(in);int start=stoi(argv[2]),end=stoi(argv[3]);assert(0<=start&&start<end&&end<=16884);
 Search pr;uint64_t hist[6]{},total=0,dead=0;int id=0;array<int,16> p;
 while(in>>p[0]){U cover=0;for(int i=0;i<16;i++){if(i)assert(bool(in>>p[i]));assert(0<=p[i]&&p[i]<120&&!(cover&view[p[i]]));cover|=view[p[i]];}assert(pc(cover)==80);int idx=id++;if(idx<start)continue;if(idx>=end)break;pr.init(p);
  U H=ALLV&~cover;vector<int> h;for(U v=H;v;v&=v-1)h.push_back(lo(v));assert(h.size()==20);uint64_t before=pr.leaves;
  for(int a=0;a<20;a++)for(int b=a+1;b<20;b++){U H1=H&~((U(1)<<h[a])|(U(1)<<h[b]));int z=pr.start(H1);if(!z)z=pr.propagate();hist[z]++;total++;if(!z)pr.dfs();}
  if(pr.leaves==before)dead++;
 }
 assert(id>=end&&total==uint64_t(end-start)*190);
 cout<<"range "<<start<<" "<<end<<" pairs="<<total<<" eliminated_orbits="<<dead<<" dfs_nodes="<<pr.nodes<<" leaves="<<pr.leaves<<"\n";
 for(int i=0;i<6;i++)cout<<"root_reason "<<i<<" "<<hist[i]<<"\n";
 return pr.leaves?1:0;
}
