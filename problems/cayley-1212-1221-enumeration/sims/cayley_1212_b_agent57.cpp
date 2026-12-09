// Independent literal RGF/label census and direct flat-refined profile DP.
// g++ -O3 -std=c++17 cayley_1212_b_agent57.cpp -o check; ./check 11 8
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <unordered_map>
#include <vector>
using namespace std;
using U=uint64_t;
static constexpr int HSIZE=5;
U pack(vector<int> const& h){ U v=0; for(int i=1;i<(int)h.size();i++) v|=U(h[i])<<(HSIZE*(i-1)); return v; }
vector<int> unpack(U v,int n){vector<int> h(n+1);for(int i=1;i<=n;i++)h[i]=(v>>(HSIZE*(i-1)))&31;return h;}
struct Key {U h,flat;bool operator==(Key const& x)const{return h==x.h&&flat==x.flat;}bool operator<(Key const& x)const{return h<x.h||(h==x.h&&flat<x.flat);}};
struct Hash {size_t operator()(Key const& x)const{return hash<U>{}(x.h^(x.flat*0x9e3779b97f4a7c15ULL));}};
using Map=unordered_map<Key,U,Hash>;
U binom(int n,int k){if(k<0||k>n)return 0;U a=1;for(int i=1;i<=k;i++)a=a*(n-i+1)/i;return a;}
int grade(U h,int n){auto v=unpack(h,n);int k=n;for(int i=1;i<=n;i++)k-=v[i]==i;return k;}
// All weak gap multisets; test the first inserted gap and all later distinct gaps.
// Map endpoints by a simultaneous scan; direct flat-mask update, never binomial inversion.
Map layer(vector<Map> const& all,int n,U& transitions){Map out;for(int m=0;m<n;m++){
 int r=n-m;
 for(auto const& [key,weight]:all[m]){
  auto h=unpack(key.h,m);vector<int> gaps(m+1),f(m+1),newh(n+1),ones;
  function<void(int,int,int)> place=[&](int g,int rem,int first){
   if(g>m){if(rem)return;int pos=0;ones.clear();U flat=0;
    for(int q=0;q<=m;q++){
     for(int z=0;z<gaps[q];z++){if(z)flat|=1ULL<<pos;ones.push_back(++pos);}
     if(q<m){if(q&&gaps[q]==0&&(key.flat>>q&1))flat|=1ULL<<pos;f[q+1]=++pos;}
    }
    assert(pos==n);int a=0,b=0;
    for(int j=1;j<=n;j++){
     if(b<r&&ones[b]==j)++b;else ++a;
     newh[j]=max(f[h[a]],b>0&&b<r?ones[b-1]:0);
    }
    Key nk{pack(newh),flat};out[nk]+=weight;transitions++;return;}
   for(int z=0;z<=rem;z++){
    if(g==m&&z!=rem)continue;
    if(z&&first>=0&&h[g]>first)continue;
    gaps[g]=z;place(g+1,rem-z,z&&first<0?g:first);
   }
  };
  place(0,r,-1);
 }
}return out;}
// Independent Dyck reconstruction: each nonterminal maps to last child of its tree.
// Verify profile, exact block grade, and the necessary flat-mask conditions.
void profile_checks(Key key,int n){auto h=unpack(key.h,n);vector<int> st,par(n+1),last(n+1),end(n+1),children(n+1),leafs(n+1);int roots=0;
 for(int i=1;i<=n;i++){
  par[i]=st.empty()?0:st.back();if(par[i]){children[par[i]]++;last[par[i]]=i;}else roots++;
  st.push_back(i);while(!st.empty()&&st.back()!=h[i]){end[st.back()]=i;st.pop_back();}
  assert((st.empty()?0:st.back())==h[i]);
 }
 assert(st.empty());vector<int> labs(n+1);iota(labs.begin(),labs.end(),0);
 for(int i=1;i<=n;i++)if(last[i])labs[last[i]]=labs[i];
 vector<int> lastpos(n+1);for(int i=1;i<=n;i++)lastpos[labs[i]]=i;
 for(int j=1;j<=n;j++){int t=0;for(int i=1;i<=j;i++)if(lastpos[labs[i]]>j)t=i;assert(t==h[j]);}
 for(int i=n;i>=1;i--){if(children[i]==0)leafs[i]=1;if(par[i])leafs[par[i]]+=leafs[i];}
 assert(grade(key.h,n)==count(children.begin()+1,children.end(),0));
 for(int i=1;i<n;i++){
  bool flat=key.flat>>i&1;
  if(flat)assert(children[i]==1);
  if(children[i]==1&&leafs[i]==1)assert(flat);
 }
}
// Literal check of inequalities for every four-index tuple; no profile criterion.
bool avoids(vector<int>const& w){int n=w.size();for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(w[i]<w[j])for(int a=j+1;a<n;a++)if(w[a]==w[i])for(int b=a+1;b<n;b++)if(w[b]==w[j])return false;return true;}
Key literal_key(vector<int>const& w,int k){int n=w.size();vector<int> last(k),h(n+1);U flat=0;for(int i=1;i<=n;i++){last[w[i-1]]=i;if(i<n&&w[i-1]==w[i])flat|=1ULL<<i;}for(int j=1;j<=n;j++)for(int i=1;i<=j;i++)if(last[w[i-1]]>j)h[j]=i;return {pack(h),flat};}
// For each unlabeled partition compute pairwise runs, then count linear extensions by subsets.
U extension_count(vector<int>const& rg,int k){vector<unsigned> pred(k);for(int a=0;a<k;a++)for(int b=a+1;b<k;b++){
 int prev=-1,runs=0,first=-1;for(int v:rg)if((v==a||v==b)&&v!=prev){if(prev<0)first=v;prev=v;runs++;}
 if(runs>=5)return 0;
 if(runs==4){assert(first==a);pred[a]|=1u<<b;} // assign numeric labels from small to large
 }
 vector<U> dp(1u<<k);dp[0]=1;for(unsigned mask=0;mask<dp.size();mask++)for(int a=0;a<k;a++)if(!(mask>>a&1)&&!(pred[a]&~mask))dp[mask|1u<<a]+=dp[mask];return dp.back();}
Map literal(int n,U& words,U& partitions,U& ds){Map res;vector<int> rg(n),w(n);function<void(int,int)> rec=[&](int i,int k){if(i==n){
 partitions++;bool primitive=true;for(int j=1;j<n;j++)primitive&=rg[j]!=rg[j-1];U expected=extension_count(rg,k),actual=0;vector<int> labels(k);iota(labels.begin(),labels.end(),0);
 do{words++;for(int j=0;j<n;j++)w[j]=labels[rg[j]];if(avoids(w)){actual++;res[literal_key(w,k)]++;}}while(next_permutation(labels.begin(),labels.end()));
 assert(actual==expected);if(primitive&&expected)ds++;return;}
 for(int v=0;v<=k;v++){rg[i]=v;rec(i+1,max(k,v+1));}
 };if(!n){res[{0,0}]=1;return res;}rg[0]=0;rec(1,1);return res;}
int main(int argc,char**argv){int N=argc>1?atoi(argv[1]):10,B=argc>2?atoi(argv[2]):8;assert(N<=12&&B<=N);vector<Map> all(1);all[0][{0,0}]=1;vector<vector<U>> C(N+1,vector<U>(N+1)),P=C;C[0][0]=P[0][0]=1;U transitions=0,words=0,partitions=0,ds=0;
 for(int n=1;n<=N;n++){
  all.push_back(layer(all,n,transitions));set<U> hs;map<int,U> grades;for(auto const&[key,w]:all[n]){profile_checks(key,n);int k=grade(key.h,n);C[n][k]+=w;if(!key.flat)P[n][k]+=w;hs.insert(key.h);}
  for(U h:hs)grades[grade(h,n)]++;
  assert(hs.size()==binom(2*n,n)/(n+1));for(int k=1;k<=n;k++){assert(grades[k]==binom(n,k)*binom(n,k-1)/n);U sum=0;for(int j=1;j<=n;j++)sum+=binom(n-1,j-1)*P[j][k];assert(sum==C[n][k]);}
  if(n<=B){auto lit=literal(n,words,partitions,ds);assert(lit==all[n]);}
  cout<<"n="<<n<<" h="<<hs.size()<<" flat-refined="<<all[n].size()<<" full="<<accumulate(C[n].begin(),C[n].end(),U(0))<<" primitive="<<accumulate(P[n].begin(),P[n].end(),U(0))<<" transitions="<<transitions<<" literal_words="<<words<<" partitions="<<partitions<<" primitive_DS="<<ds<<endl;
 }
 cout<<"PASS direct primitive transfer, literal four-index checks, subset linear extensions, Catalan/Narayana and run-inflation identity"<<endl;
}
