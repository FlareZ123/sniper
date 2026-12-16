// Exact compressed-state spatial-rank upper certificate for pure even-two words.
// Usage: ./three_cluster t e b K L ; t <= 20, small b, fixed K.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <numeric>
#include <string>
#include <vector>
using namespace std;using U=__uint128_t;
U F[41]; string show(U a){if(!a)return "0";string s;while(a){s.push_back('0'+a%10);a/=10;}reverse(s.begin(),s.end());return s;}
int t,e,b,K,L,n,g,Amin;vector<int> gaps,lab,carry,cl,ends,cap,bs,ranks;U maxv=0;uint64_t states=0,assigns=0,groups=0,fail=0;vector<int>witness;
void audit(){
 lab.assign(t,0);for(int i=1;i<t;i++)lab[i]=lab[i-1]+1+gaps[i-1];assert(lab.back()+gaps.back()==n-1);
 carry.assign(t,0);int q=0,last=-1;for(int i=0;i<t;i++){int zeros=lab[i]-last-1;if(q<zeros)return;q-=zeros;carry[i]=q;q++;last=lab[i];}if(q<gaps.back()||q-gaps.back()!=e)return;
 cl.assign(t,0);cap.assign(K,0);int k=0;for(int i=0;i<t;i++){if(i&&gaps[i-1]>=2)k++;cl[i]=k;cap[k]++;}assert(k+1==K);
 states++;map<vector<int>,U> sum;bs.assign(K,0);ranks.assign(t,0);
 auto suffix=[&](auto&&self,int i,int left)->void{
  if(i<K){for(int x=0;x<=min(cap[i],left);x++){bs[i]=x;self(self,i+1,left-x);}return;}if(left)return;
  vector<int> B;int off=0;for(int a=0;a<K;a++){for(int j=off+cap[a]-bs[a];j<off+cap[a];j++)B.push_back(j);off+=cap[a];}
  vector<int> pos(t,0);for(int j:B)pos[j]=1;
  int x=0,y=0,z=0;for(int j=0;j<t-1;j++)if(lab[j+1]==lab[j]+1){if(!pos[j]&&!pos[j+1])x++;else if(pos[j]&&pos[j+1])y++;else if(!pos[j]&&pos[j+1])z++;else assert(false);}
  if(x+y>L||x>L||L>x+b)return;
  map<vector<int>,U> byB;
  auto bits=[&](auto&&rec,int j,int longs)->void{
   if(j<(int)B.size()){
    int a=B[j];bool forced2=a>0&&pos[a-1]&&lab[a-1]+1==lab[a];
    if(!forced2&&carry[a]>=1){ranks[a]=1;rec(rec,j+1,longs);}
    if(carry[a]>=2&&longs<L){ranks[a]=2;rec(rec,j+1,longs+1);}
    ranks[a]=0;return;
   }
   if(longs!=L)return;assigns++;
   array<int,40> lo{},hi{};
   for(int a=0;a<t;a++){
    int at=lab[a]+ranks[a];for(int c=0;c<a;c++){if(lo[c]>=at)lo[c]+=2;if(hi[c]>=at)hi[c]+=2;}
    lo[a]=at;hi[a]=at+1;
   }
   vector<int> big;vector<int> units(K,0);for(int a=0;a<t;a++){
    int d0=lo[a]-lab[a],d1=hi[a]-lab[a];int ev=(d0%2)?d1:d0,od=(d0%2)?d0:d1;
    assert(ev==(pos[a]?2:0));if(od>1)big.push_back(od);else if(pos[a]){assert(ranks[a]==1);units[cl[a]]++;}
   }
   assert((int)big.size()==L);sort(big.begin(),big.end());U w=F[t-L];for(int a=0;a<L;){int c=a+1;while(c<L&&big[c]==big[a])c++;w*=F[c-a];a=c;}
   for(int a:units){assert(w%F[a]==0);w/=F[a];}
   byB[big]+=w;
  };
  bits(bits,0,x);
  U ev=F[b]*F[t-b];for(int a:bs){assert(ev%F[a]==0);ev/=F[a];}
  int kk=t-e+1+(pos[t-1]&&lab.back()==n-1);U cond=min(ev,F[kk]);
  for(auto&[key,w]:byB)sum[key]+=min(w,cond);
 };
 suffix(suffix,0,b);
 for(auto&[key,w]:sum){groups++;if(w>maxv){maxv=w;witness=gaps;}if(w>F[t-e/2]){if(fail++<3){cerr<<"FAIL "<<show(w)<<" vs "<<show(F[t-e/2])<<" gaps";for(int a:gaps)cerr<<" "<<a;cerr<<" big";for(int a:key)cerr<<" "<<a;cerr<<"\n";}}}
}
void gen(int i,int rem,int adj,int k){
 // t-1 inter-double gaps, then trailing zeros. No leading idle zeros.
 if(i==t-1){if(k==K-1&&adj>=Amin&&adj<=L+min(K,b)){gaps[i]=rem;audit();}return;}
 int slots=t-1-i;
 if(k>K-1||k+slots<K-1||adj>L+min(K,b)||adj+slots<Amin)return;
 // Need at least 2 zeros in each remaining cluster separator, and one in
 // every nonadjacent nonseparator gap.
 int needK=K-1-k;int maxAdj=L+min(K,b)-adj;
 if(rem<max(0,slots-needK-maxAdj)+2*needK)return;
 if(maxAdj>0){gaps[i]=0;gen(i+1,rem,adj+1,k);}
 if(rem>=1){gaps[i]=1;gen(i+1,rem-1,adj,k);}
 if(k<K-1)for(int z=2;z<=rem;z++){gaps[i]=z;gen(i+1,rem-z,adj,k+1);}
}
int main(int argc,char**argv){if(argc!=6)return 2;t=atoi(argv[1]);e=atoi(argv[2]);b=atoi(argv[3]);K=atoi(argv[4]);L=atoi(argv[5]);assert(t<=20&&t>0&&K>0&&b<t&&e>=2);n=2*t-e;g=t-e;Amin=e+K-2;F[0]=1;for(int i=1;i<=t;i++)F[i]=F[i-1]*i;gaps.resize(t);gen(0,g,0,0);cout<<"t="<<t<<" e="<<e<<" b="<<b<<" K="<<K<<" L="<<L<<" states="<<states<<" ranks="<<assigns<<" groups="<<groups<<" max="<<show(maxv)<<" target="<<show(F[t-e/2])<<" failures="<<fail<<" witness gaps";for(int x:witness)cout<<" "<<x;cout<<"\n";return fail!=0;}
