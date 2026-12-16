#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <map>
#include <numeric>
#include <string>
#include <vector>
using namespace std;
using I=uint64_t;
using State=string;
using Counts=map<State,I>;
using Arc=pair<int,int>;
State skyline(int n,const vector<Arc>& e){State s(n,'\0'); for(auto [i,j]:e)for(int c=i;c<j;c++)s[c-1]=max(s[c-1],char(i));return s;}
vector<Arc> canon(const State& s){vector<Arc> e;for(int i=1;i<=int(s.size());i++)if(s[i-1]==i){int t=i;for(int j=i+1;j<=int(s.size());j++)if(s[j-1]==i)t=j;e.emplace_back(i,t+1);}return e;}
vector<Arc> realarcs(const vector<int>& w){vector<Arc> e;vector<int> last(w.size()+1,0);for(int j=1;j<=int(w.size());j++){int a=w[j-1];if(last[a])e.emplace_back(last[a],j);last[a]=j;}return e;}
bool crossing(Arc a,Arc b){auto [i,j]=a;auto [s,t]=b;return(i<s&&s<j&&j<t)||(s<i&&i<t&&t<j);}
bool avoids(const vector<int>& w){int n=w.size();for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(w[i]<w[j])for(int k=j+1;k<n;k++)if(w[i]==w[k])for(int l=k+1;l<n;l++)if(w[j]==w[l])return false;return true;}
bool primitive(const vector<int>& w){return adjacent_find(w.begin(),w.end())==w.end();}
I choose(int n,int k){if(k<0||k>n)return 0;I z=1;for(int i=1;i<=k;i++)z=z*(n-i+1)/i;return z;}
int grade(const State& s){int k=s.size();for(int i=1;i<=int(s.size());i++)k-=s[i-1]==i;return k;}
I extensions(const vector<int>& w,int k){ // blocks are numbered in first-occurrence order
 vector<int> pred(k,0);for(int a=1;a<=k;a++)for(int b=a+1;b<=k;b++){int prev=0,runs=0,first=0;for(int c:w)if((c==a||c==b)&&c!=prev){if(!first)first=c;prev=c;runs++;}if(runs>=5)return 0;if(runs==4){assert(first==a);pred[b-1]|=1<<(a-1);}}
 vector<I> dp(1<<k);dp[0]=1;for(int m=0;m<(1<<k);m++)for(int b=0;b<k;b++)if(!(m&(1<<b))&&(pred[b]&m)==pred[b])dp[m|(1<<b)]+=dp[m];return dp.back();}
int main(int argc,char**argv){int N=argc>1?atoi(argv[1]):10,B=argc>2?atoi(argv[2]):8;assert(N<=14&&B<=10&&B<=N);vector<Counts> dp(N+1);dp[0][""]=1;vector<vector<I>> C(N+1,vector<I>(N+1)),P=C;C[0][0]=P[0][0]=1;I transitions=0,words=0,partitions=0,ds=0;
 for(int n=1;n<=N;n++){
  // Rebuild using noncrossing canonical arcs, rather than author profile-update formula.
  for(int m=0;m<n;m++)for(auto const& [s,count]:dp[m]){
   auto e=canon(s);assert(skyline(m,e)==s);vector<int> gaps(n-m),embed(m+1),newpos(n-m);function<void(int,int)> rec=[&](int p,int low){if(p<int(gaps.size())){for(int g=low;g<=m;g++){if(p&&s.size()&&g&&s[g-1]>gaps[0])continue;gaps[p]=g;rec(p+1,g);}return;}
     int t=0,j=0;vector<Arc> f;for(int g=0;g<=m;g++){while(t<int(gaps.size())&&gaps[t]==g)newpos[t++]=++j;if(g<m)embed[g+1]=++j;}assert(j==n&&t==int(gaps.size()));for(auto [a,b]:e)f.emplace_back(embed[a],embed[b]);for(int i=1;i<t;i++)f.emplace_back(newpos[i-1],newpos[i]);auto out=skyline(n,f);assert(grade(out)==grade(s)+1);dp[n][out]+=count;transitions++;};rec(0,0);
  }
  for(auto const& [s,count]:dp[n]){auto e=canon(s);assert(skyline(n,e)==s);for(auto a:e)for(auto b:e)assert(!crossing(a,b));C[n][grade(s)]+=count;}
  vector<I> stateGrade(n+1);for(auto const& [s,count]:dp[n])stateGrade[grade(s)]++;for(int k=1;k<=n;k++)assert(stateGrade[k]==choose(n,k)*choose(n,k-1)/n);
  for(int k=1;k<=n;k++){I plus=0,minus=0;for(int m=1;m<=n;m++){I term=choose(n-1,m-1)*C[m][k];if((n-m)%2)minus+=term;else plus+=term;}assert(plus>=minus);P[n][k]=plus-minus;}
  if(n<=B){Counts brute;vector<I> prim(n+1),poset(n+1);vector<int> w(n);w[0]=1;
   function<void(int,int)> rgs=[&](int i,int k){if(i<n){for(int a=1;a<=k+1;a++){w[i]=a;rgs(i+1,max(k,a));}return;}partitions++;I ec=extensions(w,k),actual=0;bool p=primitive(w);if(p){poset[k]+=ec;ds++;}vector<int> lab(k);iota(lab.begin(),lab.end(),1);do{vector<int> v(n);for(int j=0;j<n;j++)v[j]=lab[w[j]-1];words++;if(avoids(v)){actual++;brute[skyline(n,realarcs(v))]++;if(p)prim[k]++;}}while(next_permutation(lab.begin(),lab.end()));assert(actual==ec);};rgs(1,1);assert(brute==dp[n]);for(int k=1;k<=n;k++)assert(prim[k]==P[n][k]&&poset[k]==P[n][k]);
  }
  cout<<n<<" states="<<dp[n].size()<<" full="<<accumulate(C[n].begin(),C[n].end(),I(0))<<" primitive="<<accumulate(P[n].begin(),P[n].end(),I(0))<<" grade:";for(int k=1;k<=n;k++)cout<<" "<<P[n][k];cout<<"\n";
 }
 cout<<"PASS transitions="<<transitions<<" packed words="<<words<<" equality partitions="<<partitions<<" primitive equality partitions="<<ds<<"\n";
}
