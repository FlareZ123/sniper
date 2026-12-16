// Exact single-odd-star local compatibility for 6 and 7 vertices.
// C++17; no floating point. Normalize the outsider order at row 0;
// use meet-in-the-middle over parity signatures, not heuristic pruning.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
constexpr int M[8][8]={{2,1,3,2,3,2,2,1},{1,2,2,1,2,1,1,2},{3,2,2,3,2,1,1,2},{2,1,3,2,1,2,2,3},{3,2,2,1,2,3,1,2},{2,1,1,2,3,2,2,3},{2,1,1,2,1,2,2,1},{1,2,2,3,2,3,1,2}};
int fact(int n){int f=1;for(int i=1;i<=n;i++)f*=i;return f;}
int type(int mask){int a[4];for(int i=0;i<4;i++)a[i]=(mask>>i&1)?1:-1;return 4*(a[0]+a[1]-a[2]-a[3]>0)+2*(a[0]-a[1]+a[2]-a[3]>0)+(a[0]-a[1]-a[2]+a[3]>0);}
// Check the complete table, not just a reported gap count.
int deficit(const vector<int>& t){
 int key=0;for(int x:t)key=10*key+x;
 if(t.size()==3)return key==35||key==247?2:0;
 switch(key){case 356:case 1247:return 4;
 case 35:case 135:case 235:case 247:case 257:case 335:case 345:case 347:
 case 355:case 357:case 2247:case 2345:case 2347:case 2447:case 2457:
 case 2467:case 2477:return 2;
 default:return 0;}
}
template<int N>void run(){
 constexpr int K=N-3,Q=N*(N-1)*(N-2)*(N-3)/24;
 const int R=fact(N-2);
 vector<array<int,4>> qs;for(int a=0;a<N;a++)for(int b=a+1;b<N;b++)for(int c=b+1;c<N;c++)for(int d=c+1;d<N;d++)qs.push_back({a,b,c,d});
 assert(qs.size()==Q);
 struct Row{uint64_t s=0;array<uint8_t,Q> mask{};};
 vector<vector<Row>> row(N,vector<Row>(R));vector<int> first;uint64_t odd=0;vector<int> star,pairs;uint64_t outmask=0;
 for(int qi=0;qi<Q;qi++){int k=0;for(int x:qs[qi])k+=x<3;if(k==3){odd|=uint64_t(1)<<qi;star.push_back(qi);}if(k==2)pairs.push_back(qi);if(k==0)outmask|=uint64_t(1)<<qi;}
 for(int v=0;v<N;v++){array<int,N-1> p;int idx=0,k0=0;for(int j=0;j<N;j++)if(j!=v)p[k0++]=j;do{
   if(v==0){vector<int> o;for(int x:p)if(x>=3)o.push_back(x);if(is_sorted(o.begin(),o.end()))first.push_back(idx);}
   array<int,N> rank{};for(int j=0;j<N-1;j++)rank[p[j]]=j;
   for(int qi=0;qi<Q;qi++){auto q=qs[qi];int l=int(find(q.begin(),q.end(),v)-q.begin());if(l==4)continue;int t[3],k=0;for(int x:q)if(x!=v)t[k++]=rank[x];int inv=(t[0]>t[1])+(t[0]>t[2])+(t[1]>t[2]);int s=1^((inv+l)&1);row[v][idx].mask[qi]=uint8_t(s<<l);row[v][idx].s|=uint64_t(s)<<qi;}
   idx++;
 }while(next_permutation(p.begin()+1,p.end()));assert(idx==R);}
 assert(first.size()==size_t(N-2));
 struct Entry{uint64_t key=~0ULL;int head=-1;};struct Core{array<uint8_t,Q> mask{};int next=-1;};
 constexpr unsigned size=1<<18;vector<Entry> map(size);vector<Core> core;core.reserve(first.size()*R*R);assert(first.size()*R*R<size);
 auto hash=[](uint64_t x){return ((x*0x9e3779b97f4a7c15ULL)>>(64-18))&(size-1);};
 for(int a:first)for(int b=0;b<R;b++)for(int c=0;c<R;c++){
  uint64_t key=row[0][a].s^row[1][b].s^row[2][c].s;unsigned h=hash(key);while(map[h].key!=~0ULL&&map[h].key!=key)h=(h+1)&(size-1);Core C;for(int qi=0;qi<Q;qi++)C.mask[qi]=row[0][a].mask[qi]|row[1][b].mask[qi]|row[2][c].mask[qi];C.next=map[h].head;map[h].key=key;map[h].head=int(core.size());core.push_back(C);
 }
 int types[16];for(int i=0;i<16;i++)types[i]=type(i);
 vector<int> best(1<<(3*K),-1);uint64_t cnt=0,lookups=0;
 auto search=[&](auto&& self,int v,uint64_t key0,const array<uint8_t,Q>& prev)->void{
  for(int d=0;d<R;d++){
   uint64_t key=key0^row[v][d].s;
   if(v==N-1){
    if(key&outmask)continue;
    unsigned h=hash(key);while(map[h].key!=~0ULL&&map[h].key!=key)h=(h+1)&(size-1);if(map[h].key!=key)continue;lookups++;
    array<uint8_t,Q> X;for(int qi=0;qi<Q;qi++)X[qi]=prev[qi]|row[v][d].mask[qi];
    for(int id=map[h].head;id!=-1;id=core[id].next){cnt++;const auto& C=core[id].mask;array<int,K> ts;for(int i=0;i<K;i++)ts[i]=types[C[star[i]]|X[star[i]]];sort(ts.begin(),ts.end());int p=0;for(int qi:pairs){int z=C[qi]|X[qi];p+=z==0||z==15;}int idx=0;for(int t:ts)idx=8*idx+t;best[idx]=max(best[idx],p);
    }
   }else{array<uint8_t,Q> X;for(int qi=0;qi<Q;qi++)X[qi]=prev[qi]|row[v][d].mask[qi];self(self,v+1,key,X);}
  }
 };
 search(search,3,odd,array<uint8_t,Q>{});
 uint64_t labeled=cnt*fact(K);assert(labeled==(N==6?187392ULL:368179584ULL));
 cout<<"n="<<N<<" normalized="<<cnt<<" labeled="<<labeled<<" signature hits="<<lookups<<'\n';
 int gaps=0,profiles=0;vector<int> ts;
 auto check=[&](auto&& self,int last)->void{
  if(int(ts.size())==K){int idx=0,upper=0;for(int x:ts)idx=8*idx+x;for(int i=0;i<K;i++)for(int j=i+1;j<K;j++)upper+=M[ts[i]][ts[j]];assert(best[idx]==upper-deficit(ts));profiles++;if(deficit(ts)){gaps++;for(int x:ts)cout<<x;cout<<" deficit "<<deficit(ts)<<'\n';}return;}
  for(int x=last;x<8;x++){ts.push_back(x);self(self,x);ts.pop_back();}
 };
 check(check,0);assert(profiles==(N==6?120:330));assert(gaps==(N==6?2:19));cout<<"profiles="<<profiles<<" strict gaps="<<gaps<<'\n';
}
int main(){run<6>();run<7>();}
