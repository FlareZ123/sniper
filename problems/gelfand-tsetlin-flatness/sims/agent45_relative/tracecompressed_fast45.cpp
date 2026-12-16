// Equal-residue compressed symmetric content-order census.
// g++ -O3 -march=native -fopenmp -std=c++20 compressed45.cpp -o compressed45
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <deque>
#include <iostream>
#include <limits>
#include <numeric>
#include <string>
#include <vector>
#include <unordered_map>
#include <omp.h>
using namespace std; using U=uint64_t; using W=__uint128_t; using I=int64_t; constexpr int MAX=23;
int p;
bool dependent(int a,int b){int d=abs(a-b);return d==0||d==1||d==p-1;}
bool canonical_append(U word,int r,int n){for(int i=1;i<n;i++,word/=p){int s=word%p;if(dependent(s,r))break;if(s>r)return false;}return true;}
int modp(I x){x%=p;return x<0?x+p:x;}
int invp(int x){for(int y=1;y<p;y++)if(x*y%p==1)return y;abort();}
int val(I x){assert(x);int e=0;while(x%p==0){x/=p;e++;}return e;}
struct Rank{int c,n=0;vector<vector<uint8_t>> rows;vector<vector<U>> bitrows;Rank(int c):c(c),rows(p==2?0:c),bitrows(p==2?c:0){} bool insert(vector<uint8_t> v){if(p==2){vector<U>b((c+63)/64);for(int i=0;i<c;i++)if(v[i])b[i/64]|=1ull<<(i%64);for(int k=0;k<(int)b.size();k++)while(b[k]){int i=64*k+__builtin_ctzll(b[k]);auto&r=bitrows[i];if(r.empty()){r=move(b);n++;return true;}for(int j=k;j<(int)b.size();j++)b[j]^=r[j];}return false;}for(int i=0;i<c;i++)if(v[i]){auto& b=rows[i];int z=v[i];if(b.empty()){int q=invp(z);for(int j=i;j<c;j++)v[j]=v[j]*q%p;b=move(v);n++;return true;}for(int j=i;j<c;j++)v[j]=modp(v[j]-z*b[j]);}return false;}};
struct State{U word=0;array<int8_t,MAX> b{};array<uint8_t,MAX> sh{};int8_t deg=0;uint8_t len=0;};
// Keep only increasing ordinary contents within each equal-residue run.
vector<State> nextlevel(const vector<State>& s,int n){vector<State> t;size_t estimate=0;for(auto& a:s){estimate++;for(int i=1;i<=a.len;i++)if(a.sh[i]<a.sh[i-1])estimate++;}t.reserve(estimate);for(auto& a:s)for(int i=0;i<=a.len;i++)if(i==0||a.sh[i]<a.sh[i-1]){State v=a;int c=int(a.sh[i])-i,r=modp(c);int b=(c-r)/p;if(!canonical_append(a.word,r,n))continue;if(n>1&&a.word%p==r&&b<=a.b[n-2])continue;v.word=a.word*p+r;v.b[n-1]=b;v.sh[i]++;v.len=max<int>(a.len,i+1);int d=0;for(int j=i+1;j<=v.len;j++)if(v.sh[j]<v.sh[j-1]&&modp(int(v.sh[j])-j)==r)d++;for(int j=i+1;j<v.len;j++)if(v.sh[j]>v.sh[j+1]&&modp(int(v.sh[j])-1-j)==r)d--;v.deg+=d;t.push_back(v);}return t;}
string wordstr(U w,int n){string s(n,'0');for(int i=n-1;i>=0;i--){s[i]=char('0'+w%p);w/=p;}return s;}
U class_size(U word,int n){if(p<=3)return 1;string s=wordstr(word,n);vector<unsigned> pred(n);for(int j=0;j<n;j++)for(int i=0;i<j;i++)if(dependent(s[i]-'0',s[j]-'0'))pred[j]|=1u<<i;unsigned all=(1u<<n)-1;unordered_map<unsigned,U> memo;auto count=[&](auto&&self,unsigned mask)->U{if(mask==all)return 1;auto it=memo.find(mask);if(it!=memo.end())return it->second;U total=0;for(int j=0;j<n;j++)if(!(mask>>j&1)&&!(pred[j]&~mask))total+=self(self,mask|(1u<<j));memo.emplace(mask,total);return total;};return count(count,0);}
struct Runs{vector<pair<int,int>> r;vector<int> weight;U m=1;int L=0;Runs(U w,int n){string s=wordstr(w,n);for(int i=0;i<n;){int j=i+1;while(j<n&&s[j]==s[i])j++;int k=j-i;r.emplace_back(i,j);for(int a=1;a<=k;a++){m*=a;weight.push_back(a);}L+=k*(k-1)/2;i=j;}}};
vector<I> point(const State& s,const Runs& R){vector<I> pt;for(auto [a,b]:R.r){vector<I> e(b-a+1);e[0]=1;for(int i=a;i<b;i++)for(int j=i-a+1;j>=1;j--)e[j]+=e[j-1]*p*s.b[i];for(int j=1;j<=b-a;j++)pt.push_back(e[j]);}return pt;}
// All values in a prefix fiber except the chosen coordinate define a Lagrange
// separator. K bounds its p-valuation; p^K R^c lies in the local order.
int getK(const vector<vector<I>>& P){int c=P.size(),n=P[0].size();vector<int>K(c);for(int j=0;j<n;j++){for(int i=0;i<c;){int k=i+1;while(k<c&&equal(P[i].begin(),P[i].begin()+j,P[k].begin()))k++;vector<I> vals;for(int a=i;a<k;a++)if(vals.empty()||vals.back()!=P[a][j])vals.push_back(P[a][j]);for(int a=i;a<k;a++)for(I x:vals)if(x!=P[a][j])K[a]+=val(x-P[a][j]);i=k;}}return *max_element(K.begin(),K.end());}
struct Order{int c,K;U M;vector<U> pow;vector<vector<U>> r;vector<int> e,ver;deque<pair<int,int>> jobs;deque<vector<U>> pending;vector<vector<I>>Y;vector<int>w;
    Order(const vector<vector<I>>&P,const vector<int>&weights,int K):c(P.size()),K(K),pow(K+2,1),r(c,vector<U>(c)),e(c,K),ver(c){for(int j=1;j<=K+1;j++){assert(W(pow[j-1])*p<numeric_limits<U>::max()/2);pow[j]=pow[j-1]*p;}M=pow[K+1];for(int i=0;i<c;i++)r[i][i]=pow[K];for(int j=0;j<(int)weights.size();j++){vector<I> y(c);for(int i=0;i<c;i++)y[i]=P[i][j]-P[0][j];if(all_of(y.begin(),y.end(),[](I a){return a==0;}))continue;auto ny=y;for(I&a:ny)a=-a;bool found=false;for(int t=0;t<(int)Y.size();t++)if(w[t]==weights[j]&&(Y[t]==y||Y[t]==ny)){found=true;break;}if(!found){Y.push_back(move(y));w.push_back(weights[j]);}}}
    U mulmod(U a,U b){if(p==2)return (a*b)&(M-1);if(M<=UINT32_MAX)return a*b%M;return W(a)*b%M;}
    U mul(U a,I b){if(b>=0)return mulmod(a,U(b)%M);U x=mulmod(a,U(-b)%M);return x?M-x:0;}
    U inv(U a){__int128 t=0,u=1,b=M,v=a;while(v){auto q=b/v,z=t-q*u;t=u;u=z;z=b-q*v;b=v;v=z;}assert(b==1);if(t<0)t+=M;return U(t);}
    void sub(vector<U>&v,const vector<U>&b,U a,int i){v[i]=0;if(p==2){U mask=M-1;for(int j=i+1;j<c;j++)v[j]=(v[j]-a*b[j])&mask;return;}for(int j=i+1;j<c;j++){U w=mulmod(a,b[j]);v[j]=v[j]>=w?v[j]-w:v[j]+M-w;}}
    void insert(vector<U>v,int start=0){for(int i=start;i<c;i++)if(v[i]){int z=0;for(U x=v[i];x%p==0;x/=p)z++;if(z<e[i]){U q=inv(v[i]/pow[z]);for(int j=i;j<c;j++)v[j]=mulmod(v[j],q);assert(v[i]==pow[z]);swap(v,r[i]);e[i]=z;jobs.emplace_back(i,++ver[i]);if(z){vector<U>w(c);bool nz=false;U scale=M/pow[z];for(int j=i+1;j<c;j++){w[j]=mulmod(r[i][j],scale);nz|=w[j]!=0;}if(nz)pending.push_back(move(w));}}assert(v[i]%pow[e[i]]==0);sub(v,r[i],v[i]/pow[e[i]],i);}}
    void close(){insert(vector<U>(c,1));while(!jobs.empty()||!pending.empty()){while(!pending.empty()){auto v=move(pending.front());pending.pop_front();insert(move(v));}if(jobs.empty())continue;auto[i,v]=jobs.front();jobs.pop_front();if(v!=ver[i])continue;auto b=r[i];for(auto& y:Y){vector<U>w(c);for(int j=i+1;j<c;j++)w[j]=mul(b[j],y[j]-y[i]);insert(move(w),i+1);}}}
    vector<uint8_t> coord(vector<U>v){vector<uint8_t>a(c);for(int i=0;i<c;i++)if(v[i]){assert(v[i]%pow[e[i]]==0);U q=v[i]/pow[e[i]];a[i]=q%p;sub(v,r[i],q,i);}return a;}
    pair<vector<int>,vector<int>> graded(){vector<vector<vector<uint8_t>>> spaces(K+1);vector<vector<vector<U>>> reps(K+1);Rank total(c);vector<int> h(K+1);for(int d=0;d<=K;d++){Rank rank(c);if(!d){vector<U> v(c,1);auto a=coord(v);assert(rank.insert(a));total.insert(a);spaces[d].push_back(move(a));reps[d].push_back(move(v));}else for(int t=0;t<(int)Y.size();t++)if(w[t]<=d)for(auto&b:reps[d-w[t]]){vector<U>v(c);for(int j=0;j<c;j++)v[j]=mul(b[j],Y[t][j]);auto a=coord(v);if(rank.insert(a)){total.insert(a);spaces[d].push_back(move(a));reps[d].push_back(move(v));}}h[d]=rank.n;}assert(total.n==c);auto q=h;if(accumulate(h.begin(),h.end(),0)>c)for(int d=0;d<=K;d++){Rank rest(c);for(int j=0;j<=K;j++)if(j!=d)for(auto&a:spaces[j])rest.insert(a);q[d]=c-rest.n;}while(h.size()>1&&!h.back()&&!q.back()){h.pop_back();q.pop_back();}return{h,q};}
};
int main(int argc,char**argv){assert(argc==3||argc==4||argc==6);p=atoi(argv[1]);int maxn=atoi(argv[2]),minn=argc>=4?atoi(argv[3]):1;int shard=argc==6?atoi(argv[4]):0,shards=argc==6?atoi(argv[5]):1;assert(shards>0&&shard>=0&&shard<shards);assert(p>=2&&p<=7&&maxn<MAX); U wordcheck=1;for(int i=0;i<maxn;i++){assert(wordcheck<=numeric_limits<U>::max()/p);wordcheck*=p;}vector<State>s(1);U I0=1,I1=1;for(int n=1;n<=maxn;n++){s=nextlevel(s,n);if(n>=2){U t=I1+(n-1)*I0;I0=I1;I1=t;}if(n<minn)continue;double start=omp_get_wtime();sort(s.begin(),s.end(),[](const State&a,const State&b){return a.word!=b.word?a.word<b.word:a.b<b.b;});vector<pair<int,int>> groups;for(int i=0;i<(int)s.size();){int k=i+1;while(k<(int)s.size()&&s[k].word==s[i].word)k++;groups.emplace_back(i,k);i=k;}U def=0,mix=0,nontriv=0,full=0,compressed=0,words=0;int maxc=0,maxK=0,bad=0;U maxm=0;
    #pragma omp parallel for schedule(dynamic,32) reduction(+:def,mix,nontriv,bad,full,compressed,words) reduction(max:maxc,maxK,maxm)
    for(int si=shard;si<(int)groups.size();si+=shards){auto[i,k]=groups[si];int c=k-i;Runs R(s[i].word,n);U orbit=class_size(s[i].word,n);words+=orbit;full+=R.m*c*orbit;maxm=max(maxm,R.m);if(R.m>1)compressed+=R.m*c*orbit;maxc=max(maxc,c);if(c==1)continue;nontriv++;vector<vector<I>> P;P.reserve(c);for(int a=i;a<k;a++)P.push_back(point(s[a],R));sort(P.begin(),P.end());assert(adjacent_find(P.begin(),P.end())==P.end());int K=getK(P);maxK=max(maxK,K);Order o(P,R.weight,K);o.close();auto[h,q]=o.graded();mix+=accumulate(h.begin(),h.end(),0)-c;
        vector<int> H(K+1);H[0]=1;for(int a=i;a<k;a++)for(int b=a;b<k;b++)if(s[a].sh==s[b].sh){int d=s[a].deg+s[b].deg+2*R.L;if(d>0&&d%2==0&&d/2<=K)H[d/2]++;}int ub=0;for(int d=0;d<(int)q.size();d++)ub+=min(q[d],H[d]);assert(ub<=c);def+=orbit*R.m*(c-ub);if(ub<c){bad++;
        #pragma omp critical
        {cout<<"BAD p="<<p<<" n="<<n<<" word="<<wordstr(s[i].word,n)<<" orbit="<<orbit<<" M="<<R.m<<" c="<<c<<" upper="<<ub<<" h=";for(int x:h)cout<<x<<",";cout<<" H=";for(int x:H)cout<<x<<",";cout<<endl;}}}
    if(shards==1)assert(full==I1);cout<<"DONE p="<<p<<" n="<<n<<" compressed_points="<<s.size()<<" full_points="<<full<<" classes="<<groups.size()<<" words="<<words<<" shard="<<shard<<"/"<<shards<<" nontrivial="<<nontriv<<" maxc="<<maxc<<" maxM="<<maxm<<" maxK="<<maxK<<" mixed="<<mix<<" bad="<<bad<<" defect="<<def<<" compressed_full_points="<<compressed<<" sec="<<omp_get_wtime()-start<<endl;
}}
