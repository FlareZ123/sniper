// Exhaustive signed mass-17 obstruction with eight negatives, 12 balanced directions.
// g++ -O3 -std=c++17 SignedEight.cpp -o check && ./check
#include <bits/stdc++.h>
using namespace std;using U=uint32_t;using W=uint64_t;using B=bitset<289>;
int mod(int a){a%=17;return a<0?a+17:a;}int iv[17],pr[18][289],dir[289][289];B fibers[18][17],ALL;
vector<U> masks(){vector<array<int,4>>M;for(int a=0;a<17;a++)for(int b=0;b<17;b++)for(int c=0;c<17;c++)for(int d=0;d<17;d++)if(mod(a*d-b*c)&&(a?a==1:b?b==1:c?c==1:d==1))M.push_back({a,b,c,d});assert(M.size()==4896);set<U>seen;vector<U>r;for(U m=0;m<(1u<<18);m++)if(__builtin_popcount(m)==12&&!seen.count(m)){r.push_back(m);for(auto A:M){U z=0;for(U u=m;u;u&=u-1){int s=__builtin_ctz(u),x=s==17?A[1]:mod(A[0]+A[1]*s),y=s==17?A[3]:mod(A[2]+A[3]*s);z|=1u<<(x?mod(y*iv[x]):17);}seen.insert(z);}}assert(r.size()==10&&seen.size()==18564);return r;}
struct Census{U mask;B good[289],bad[289];array<int,8>s;W visits=0,leaves=0,weight=0,fiber=0;
 Census(U m):mask(m){for(int p=0;p<289;p++)for(int q=0;q<289;q++)if(p!=q)((mask>>dir[p][q]&1)?bad[p]:good[p]).set(q);}
 void leaf(int paired){leaves++;int K=__builtin_popcount((unsigned)paired)/2,budget=8-2*K;assert(budget>=0);B pos=ALL;for(int p:s)pos.reset(p);array<B,4> count{};for(int p:s){B carry=bad[p]&pos;for(int k=0;k<4;k++){B next=count[k]&carry;count[k]^=carry;carry=next;}}
  array<B,9>layer;int left=25,lower=0;for(int w=8;w>=0;w--){B b=pos;for(int k=0;k<4;k++)b&=(w>>k&1)?count[k]:~count[k];layer[w]=b;int take=min(left,(int)b.count());left-=take;lower+=(8-w)*take;}assert(!left);if(lower>budget)return;weight++;
  for(U u=mask;u;u&=u-1){int d=__builtin_ctz(u),cost=0,need[17];fill(need,need+17,1);for(int p:s)need[pr[d][p]]++;for(int a=0;a<17;a++){int left=need[a];for(int w=8;w>=0&&left;w--){int n=min(left,(int)(layer[w]&fibers[d][a]).count());left-=n;cost+=(8-w)*n;}if(left||cost>budget)return;}}
  fiber++;
 }
 void rec(int k,int paired,B cand){visits++;if(k==8){leaf(paired);return;}if((int)cand.count()<8-k)return;
  for(int p=cand._Find_first();p<289;p=cand._Find_next(p)){cand.reset(p);if((int)cand.count()<7-k)return;int v=-1;bool ok=true;for(int j=0;j<k;j++)if(mask>>dir[s[j]][p]&1){if(v>=0||(paired>>j&1)){ok=false;break;}v=j;}if(!ok)continue;s[k]=p;int np=paired;B next=cand;if(v>=0){np|=(1<<v)|(1<<k);next&=good[s[v]]&good[p];}rec(k+1,np,next);}
 }
 void run(){s[0]=0;for(int p=1;p<34;p++)if(p==1||p>=17){s[1]=p;int paired=(mask>>dir[0][p]&1)?3:0;B c=ALL;for(int i=0;i<=p;i++)c.reset(i);if(paired)c&=good[0]&good[p];rec(2,paired,c);}}
};
int main(){for(int a=1;a<17;a++)for(int b=1;b<17;b++)if(a*b%17==1)iv[a]=b;for(int p=0;p<289;p++){ALL.set(p);for(int d=0;d<18;d++){pr[d][p]=d==17?p/17:mod(p%17-d*(p/17));fibers[d][pr[d][p]].set(p);}}for(int p=0;p<289;p++)for(int q=0;q<289;q++)if(p!=q){dir[p][q]=p/17==q/17?17:mod((p%17-q%17)*iv[mod(p/17-q/17)]);assert(pr[dir[p][q]][p]==pr[dir[p][q]][q]);}
 W v=0,l=0,w=0,f=0;for(U m:masks()){Census c(m);c.run();cout<<m<<" visits "<<c.visits<<" leaves "<<c.leaves<<" weight "<<c.weight<<" fiber "<<c.fiber<<"\n";v+=c.visits;l+=c.leaves;w+=c.weight;f+=c.fiber;}assert(v==1578694&&l==323891&&w==653&&f==0);cout<<"TOTAL visits "<<v<<" leaves "<<l<<" weight "<<w<<" fiber "<<f<<"\n";}
