#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <vector>
using namespace std;
constexpr int q=5,N=1<<(q*(q-1)),ALL=(1<<q)-1;
using R=array<int,q>;
int enc(int x,int c){return (x&((1<<c)-1))|((x>>(c+1))<<c);}
int dec(int x,int c){return (x&((1<<c)-1))|((x>>c)<<(c+1));}
R unpack(int id){R r{};for(int c=0;c<q;c++)r[c]=dec((id>>(4*c))&15,c);return r;}
int pack(R r){int id=0;for(int c=0;c<q;c++)id|=enc(r[c],c)<<(4*c);return id;}
void prod(const array<vector<int>,q>& opts,int c,int id,vector<uint8_t>& seen,vector<int>& next){if(c==q){if(!seen[id]){seen[id]=1;next.push_back(id);}return;}for(int x:opts[c])prod(opts,c+1,id|(enc(x,c)<<(4*c)),seen,next);}
vector<int> initial(int A){array<vector<int>,q> opts;for(int c=0;c<q;c++){int s=A&~(1<<c);if(!s)opts[c].push_back(0);else for(int u=0;u<q;u++)if(s>>u&1)opts[c].push_back(s^(1<<u));}vector<uint8_t> seen(N);vector<int> out;prod(opts,0,0,seen,out);return out;}
array<vector<int>,q> succ(R r){bool ok[1<<q]={true};for(int m=1;m<=ALL;m++){int bit=m&-m,b=__builtin_ctz((unsigned)bit),other=m^bit;ok[m]=ok[other];for(int c=0;c<q;c++)if(other>>c&1)ok[m]&=!(r[b]&r[c]);}array<vector<int>,q> opts;for(int c=0;c<q;c++){int avail=ALL^(1<<c);for(int m=avail;;m=(m-1)&avail){if(ok[m]){bool maximal=true;for(int b=0;b<q;b++)if((avail&~m)>>b&1)if(ok[m|(1<<b)])maximal=false;if(maximal)opts[c].push_back(avail^m);}if(!m)break;}}return opts;}
bool terminal(R r,int B){int seen=0;for(int b=0;b<q;b++)if(B>>b&1){if(seen&r[b])return false;seen|=r[b];}return true;}
int main(){
 const size_t expected[2][7]={{72,6960,23774,25974,27074,27624,27624},{324,5482,16100,22124,22124,22124,22124}};
 for(int a:{3,4}){int A=(1<<a)-1;auto curr=initial(A);vector<uint8_t> seen(N);bool fixed=false;
  for(int step=0;step<7;step++){
   assert(curr.size()==expected[a-3][step]);int triples=0;
   for(int id:curr){R r=unpack(id);int D=0,count=0;
    for(int b=0;b<q;b++)assert(r[b]!=0&&!(r[b]&(1<<b)));
    for(int B=1;B<=ALL;B++)if(__builtin_popcount((unsigned)B)==3&&terminal(r,B)){D=B;count++;}
    if(a==4){assert(count==0);for(int b=0;b<q;b++)assert(__builtin_popcount((unsigned)r[b])>=2);}
    else if(count){assert(count==1);triples++;int cover=0,single=0,doubles=0;for(int b=0;b<q;b++)if(D>>b&1){cover|=r[b];single+=__builtin_popcount((unsigned)r[b])==1;doubles+=__builtin_popcount((unsigned)r[b])==2;}
     int c=__builtin_ctz((unsigned)(ALL^D)),e=__builtin_ctz((unsigned)((ALL^D)&~(1<<c)));assert(r[c]&r[e]);assert(__builtin_popcount((unsigned)r[c])>=2&&__builtin_popcount((unsigned)r[e])>=2);
     if(step==0){assert(D==A&&single==3&&cover==A);}else{assert(single==1&&doubles==2&&cover==ALL);}
    }
   }
   printf("A=%d transitions=%d states=%zu disjoint-triple states=%d\n",a,step,curr.size(),triples);
   fill(seen.begin(),seen.end(),0);vector<int> next;for(int id:curr)prod(succ(unpack(id)),0,0,seen,next);sort(curr.begin(),curr.end());sort(next.begin(),next.end());if(curr==next){fixed=true;break;}curr=move(next);
  }assert(fixed);
 }puts("PASS: exact minimal-transition closure and all triple invariants");
}
