// Exact finite A-only minimax. New shifted priority + prefix-sum finishers.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <string>
#include <unordered_map>
#include <utility>
#include <vector>
using namespace std;
constexpr int P=9, ALL=(1<<P)-1, MAXQ=16;
using State=vector<uint16_t>;int q;
long long calls,hits,fin,ufin,ff;
struct Bound{int lose=-1,win=10000;};unordered_map<string,Bound> memo;
int pc(unsigned x){return __builtin_popcount(x);}
// Exact floor of W times max_s (k+p-s+1) P(c chosen).
int rtab[P+1][P+1][MAXQ+2][MAXQ+1];
int bnd(int p,int k,int t,int w){return rtab[p][k][t][w];}
void precompute(){for(int p=1;p<=P;p++)for(int k=0;k+p<=P;k++)for(int t=1;t<=MAXQ+1;t++)for(int w=0;w<=MAXQ;w++){
 int best=0;__int128 num=1,den=1;for(int s=1;s<=p;s++){
  if(t>1){num*=s*(t-1);den*=s*(t-1)+1;}else{num=0;den=1;}
  best=max(best,int((__int128)w*(k+p-s+1)*(den-num)/den));
 }
 // Sharp all-t coefficient for p<=8, with shifted multiplier bounded using |D|>=1.
 if(!k){int a[]={0,3,6,9,12,16,20,24,28};if(p<=8)best=min(best,a[p]*w/(3*t));}
 rtab[p][k][t][w]=best;
}}
int repair(const State&s,int limit){
 int bcolors=0;unsigned free=0;array<int,P> sizes{};
 for(int x:s){if(x>>P)bcolors++;else free|=x&ALL;for(int i=0;i<P;i++)if(x>>i&1)sizes[i]++;}
 int best=limit+1,cost=0;for(int i=0;i<P;i++)if(!(free>>i&1))cost+=bcolors-sizes[i]+1;
 if(cost<=limit)return cost;
 array<vector<int>,P> lst;for(int x:s)for(int i=0;i<P;i++)if(x>>i&1)lst[i].push_back(x);
 auto go=[&](auto&&self,int covered,int ct,int weight)->void{
  if(ct*weight>=best)return;
  if(covered==ALL){best=ct*weight;return;}
  int v=-1,sz=100;for(int i=0;i<P;i++)if(!(covered>>i&1)&&(int)lst[i].size()<sz){v=i;sz=lst[i].size();}
  int last=-1;for(int x:lst[v]){if(x==last)continue;last=x;self(self,covered|(x&ALL),ct+1,weight+(x>>P));if(!best)return;}
 };go(go,0,0,0);return best;
}
// Exact row-permutation canonicalization; color labels never enter the key.
string key(const State&s){
 array<vector<int>,P> sig;array<array<int,P>,P> pair{};
 for(int x:s)for(int i=0;i<P;i++)if(x>>i&1){sig[i].push_back((x>>P)*16+pc(x&ALL));for(int j=0;j<P;j++)if(x>>j&1)pair[i][j]++;}
 for(auto&v:sig)sort(v.begin(),v.end());
 array<int,P> order;for(int i=0;i<P;i++)order[i]=i;
 sort(order.begin(),order.end(),[&](int a,int b){return sig[a]<sig[b]||(sig[a]==sig[b]&&a<b);});
 array<int,P> rank{};for(int i=1;i<P;i++)rank[order[i]]=rank[order[i-1]]+(sig[order[i]]!=sig[order[i-1]]);
 array<array<int,P>,P> ps{};for(int i=0;i<P;i++){for(int j=0;j<P;j++)ps[i][j]=rank[j]*128+pair[i][j];sort(ps[i].begin(),ps[i].end());}
 sort(order.begin(),order.end(),[&](int a,int b){if(rank[a]!=rank[b])return rank[a]<rank[b];if(ps[a]!=ps[b])return ps[a]<ps[b];return a<b;});
 State best;bool first=true;
 array<uint64_t,P> inc{};bool small=s.size()<=64;if(small)for(int h=0;h<(int)s.size();h++)for(int j=0;j<P;j++)if(s[h]>>j&1)inc[j]|=1ull<<h;
 auto less=[&](int a,int b){return small?inc[a]<inc[b]:a<b;};
 auto rec=[&](auto&&self,int i)->void{
  if(i==P){array<int,P> perm;for(int j=0;j<P;j++)perm[order[j]]=j;State t;for(int x:s){int z=x&~ALL;for(int j=0;j<P;j++)if(x>>j&1)z|=1<<perm[j];t.push_back(z);}sort(t.begin(),t.end());if(first||t<best){best=move(t);first=false;}return;}
  int j=i+1;while(j<P&&rank[order[i]]==rank[order[j]]&&ps[order[i]]==ps[order[j]])j++;
  sort(order.begin()+i,order.begin()+j,less);do{self(self,j);}while(next_permutation(order.begin()+i,order.begin()+j,less));
 };rec(rec,0);
 string k;for(int x:best){k.push_back(char(x&255));k.push_back(char(x>>8));}return k;
}
struct Strategy{int h,t,repair,bound;};vector<Strategy> strategies;
void set_strategies(const vector<int>&w){strategies.clear();int s=0,m=w.size();for(int h=0;h<=m;h++){for(int t=1;t<=m-h+1;t++){
 int r=h+t-1,tail=0;for(int j=r;j<min(m,r+P);j++)tail+=w[j];
 int b=t>m-h?0:min(bnd(P,0,t,q-s),P*tail);strategies.push_back({h,t,b,P*(h+t)+b});
 }if(h<m)s+=w[h];}sort(strategies.begin(),strategies.end(),[](auto a,auto b){return a.bound<b.bound;});}
bool uniform(const State&s,int rem){
 array<int,P> sizes{};vector<int> b;for(int x:s){if(x>>P)b.push_back(x);for(int j=0;j<P;j++)sizes[j]+=x>>j&1;}reverse(b.begin(),b.end());
 for(int z=0;z<min(16,(int)strategies.size());z++){
  auto[h,t,rep,raw]=strategies[z];if(rep>rem)continue;array<int,P> forbidden{};for(int i=0;i<h;i++)for(int j=0;j<P;j++)forbidden[j]+=b[i]>>j&1;
  int c=rep;for(int j=0;j<P;j++)if(sizes[j]-forbidden[j]<t)c+=h+t-sizes[j];if(c<=rem)return true;
 }return false;
}
// Freeze one existing color. Complete remaining rows using shifted priority or
// a tail window of distinct allowed colors. All charges are pessimistic.
bool freeze(const State&s,int rem){
 array<int,P> sizes{};vector<int> b;for(int x:s){if(x>>P)b.push_back(x);for(int j=0;j<P;j++)sizes[j]+=x>>j&1;}reverse(b.begin(),b.end());
 for(int i=0;i<(int)s.size();i++){
  int x=s[i];if(i&&x==s[i-1])continue;int mask=x&ALL,w=x>>P,p=P-pc(mask);if(!mask||!p||pc(mask)<2&&w>0)continue;int fixed=(p+1)*w;if(fixed>rem)continue;
  vector<int> v=b;if(w){auto it=find(v.begin(),v.end(),x);assert(it!=v.end());v.erase(it);}int m=v.size(),W=q-w;array<int,P> forb{};
  for(int h=0;h<=m;h++){
   if(h&&W<0)abort();
   for(int t=1;t<=m-h+1;t++){
    int c=0;for(int j=0;j<P;j++)if(!(mask>>j&1)&&sizes[j]-forb[j]<t)c+=h+t-sizes[j];if(c+fixed>rem)continue;
    int tail=0;for(int j=h+t-1;j<min(m,h+t-1+p);j++)tail+=v[j]>>P;
    int R=min(bnd(p,1,t,W),(p+1)*tail);
    if(c+fixed+R<=rem)return true;
   }
   if(h<m){W-=v[h]>>P;for(int j=0;j<P;j++)forb[j]+=v[h]>>j&1;}
  }
 }
 return false;
}
bool win(const State&s,int rem){
 ++calls;if(repair(s,rem)<=rem){++fin;return true;}if(!rem)return false;if(uniform(s,rem)){++ufin;return true;}if(freeze(s,rem)){++ff;return true;}
 string k=key(s);auto it=memo.find(k);if(it!=memo.end()){if(rem>=it->second.win){++hits;return true;}if(rem<=it->second.lose){++hits;return false;}}
 vector<pair<int,int>> choices;for(int i=0;i<P;i++){
  bool same=false;for(int j=0;j<i;j++){bool eq=true;for(int x:s)if(((x>>i)^(x>>j))&1){eq=false;break;}if(eq){same=true;break;}}
  if(same)continue;int sz=0;for(int x:s)sz+=(x>>i)&1;choices.emplace_back(sz,i);
 }sort(choices.begin(),choices.end());
 for(auto [size,v]:choices){bool all=true;int bit=1<<v;
  for(int i=(int)s.size()-1;i>=-1;i--){if(i>=0&&((s[i]&bit)||(i+1<(int)s.size()&&s[i]==s[i+1])))continue;
   State t=s;if(i<0)t.push_back(bit);else t[i]|=bit;sort(t.begin(),t.end());if(!win(t,rem-1)){all=false;break;}}
  if(all){auto&b=memo[k];b.win=min(b.win,rem);return true;}
 }auto&b=memo[k];b.lose=max(b.lose,rem);return false;
}
int budget,part_first=1,part_last=1000000000;long long part_index=0;long long initial_count,losses,partitions,analytic,peakmemo;vector<int> bw;
void check_initial(const State&s0){State s=s0;sort(s.begin(),s.end());++initial_count;if(!win(s,budget-P-q)){++losses;if(losses<=4){cerr<<"loss q="<<q<<" state";for(int x:s)cerr<<' '<<(x&ALL)<<':'<<(x>>P);cerr<<'\n';}}}
void apart(int rem,int lo,int used,State&s){if(!rem){check_initial(s);return;}for(int x=lo;x<=rem;x++){int mask=((1<<x)-1)<<used;s.push_back(mask);apart(rem-x,x,used+x,s);s.pop_back();}}
void shared(int i,int rem,int lo,int used,State&s){if(i==(int)bw.size()){apart(rem,1,used,s);return;}if(i==0||bw[i]!=bw[i-1])lo=0;for(int x=lo;x<=rem;x++){int mask=((1<<x)-1)<<used;s.push_back((bw[i]<<P)|mask);shared(i+1,rem-x,x,used+x,s);s.pop_back();}}
void bpart(int n,int cap){if(!n){++part_index;if(part_index<part_first||part_index>part_last)return;++partitions;set_strategies(bw);if(q+strategies[0].bound<=budget){++analytic;return;}memo.clear();State s;shared(0,P,0,0,s);peakmemo=max(peakmemo,(long long)memo.size());cerr<<"q="<<q<<" part="<<part_index<<" calls="<<calls<<" losses="<<losses<<'\n';return;}for(int x=min(n,cap);x>=1;x--){bw.push_back(x);bpart(n-x,x);bw.pop_back();}}
int main(int argc,char**argv){precompute();int first=argc>1?stoi(argv[1]):9,last=argc>2?stoi(argv[2]):16;assert(9<=first&&first<=last&&last<=16);
 int lower[]={57,61,65,68,72,76,79,83};
 if(argc>3)part_first=stoi(argv[3]);if(argc>4)part_last=stoi(argv[4]);assert(1<=part_first&&part_first<=part_last);long long total_losses=0;for(q=first;q<=last;q++){budget=lower[q-9]-1;initial_count=losses=partitions=analytic=peakmemo=calls=hits=fin=ufin=ff=0;part_index=0;bpart(q,q);cout<<q<<' '<<budget<<' '<<part_first<<' '<<min<long long>(part_last,part_index)<<' '<<partitions<<' '<<analytic<<' '<<initial_count<<' '<<losses<<' '<<calls<<' '<<peakmemo<<' '<<hits<<' '<<fin<<' '<<ufin<<' '<<ff<<endl;total_losses+=losses;}return total_losses!=0;}
