// Exact degree-wise fixed-space obstruction for arbitrary small primes.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <deque>
#include <iostream>
#include <map>
#include <numeric>
#include <string>
#include <vector>
#include <omp.h>
using namespace std;using U=uint32_t;using W=uint64_t;constexpr int MAX=18;
int p;
int modp(int x){x%=p;return x<0?x+p:x;}
int invp(int x){for(int y=1;y<p;y++)if(x*y%p==1)return y;abort();}
struct Rank{int c,n=0;vector<vector<uint8_t>> rows;Rank(int c):c(c),rows(c){}bool insert(vector<uint8_t> v){for(int i=0;i<c;i++)if(v[i]){auto& b=rows[i];int z=v[i];if(b.empty()){int q=invp(z);for(int j=i;j<c;j++)v[j]=v[j]*q%p;b=move(v);n++;return true;}for(int j=i;j<c;j++)v[j]=modp(v[j]-z*b[j]);}return false;}};
struct State{W word=0;array<int8_t,MAX> b{};array<uint8_t,MAX> sh{};int8_t deg=0;uint8_t len=0;};
vector<State> nextlevel(const vector<State>& s,int n){vector<State> t;size_t estimate=0;for(auto& a:s){estimate++;for(int i=1;i<=a.len;i++)if(a.sh[i]<a.sh[i-1])estimate++;}t.reserve(estimate);for(auto& a:s)for(int i=0;i<=a.len;i++)if(i==0||a.sh[i]<a.sh[i-1]){State v=a;int c=int(a.sh[i])-i,r=modp(c);v.word=a.word*p+r;v.b[n-1]=(c-r)/p;v.sh[i]++;v.len=max<int>(a.len,i+1);int d=0;for(int j=i+1;j<=v.len;j++)if(v.sh[j]<v.sh[j-1]&&modp(int(v.sh[j])-j)==r)d++;for(int j=i+1;j<v.len;j++)if(v.sh[j]>v.sh[j+1]&&modp(int(v.sh[j])-1-j)==r)d--;v.deg+=d;t.push_back(v);}assert(t.size()==estimate);return t;}
int val(int x){assert(x);int e=0;while(x%p==0){x/=p;e++;}return e;}
int getK(const State* s,int c,int n){vector<int> K(c);for(int j=0;j<n;j++){for(int i=0;i<c;){int k=i+1;while(k<c&&equal(s[i].b.begin(),s[i].b.begin()+j,s[k].b.begin()))k++;vector<int> vals;for(int a=i;a<k;a++)if(vals.empty()||vals.back()!=s[a].b[j])vals.push_back(s[a].b[j]);for(int a=i;a<k;a++)for(int x:vals)if(x!=s[a].b[j])K[a]+=1+val(x-s[a].b[j]);i=k;}}return *max_element(K.begin(),K.end());}
struct Order{int c,K;U M;vector<U> pow;vector<vector<U>> r;vector<int> e,ver;deque<pair<int,int>> jobs;deque<vector<U>> pending;vector<vector<int>>Y;
    Order(const State*s,int c,int n,int K):c(c),K(K),pow(K+2,1),r(c,vector<U>(c)),e(c,K),ver(c){for(int j=1;j<=K+1;j++){assert(W(pow[j-1])*p<UINT32_MAX/2);pow[j]=pow[j-1]*p;}M=pow[K+1];for(int i=0;i<c;i++)r[i][i]=pow[K];for(int j=0;j<n;j++){vector<int> y(c);for(int i=0;i<c;i++)y[i]=p*(s[i].b[j]-s[0].b[j]);if(all_of(y.begin(),y.end(),[](int a){return a==0;}))continue;auto ny=y;for(int&a:ny)a=-a;if(find(Y.begin(),Y.end(),y)==Y.end()&&find(Y.begin(),Y.end(),ny)==Y.end())Y.push_back(move(y));}}
    inline U mod(W x){return x%M;}inline U mul(U a,int b){if(b>=0)return mod(W(a)*b);U x=mod(W(a)*(-b));return x?M-x:0;}
    U inv(U a){int64_t t=0,u=1,b=M,v=a;while(v){auto q=b/v,w=t-q*u;t=u;u=w;w=b-q*v;b=v;v=w;}assert(b==1);if(t<0)t+=M;return U(t);}
    void sub(vector<U>&v,const vector<U>&b,U a,int i){v[i]=0;for(int j=i+1;j<c;j++){U w=mod(W(a)*b[j]);v[j]=v[j]>=w?v[j]-w:v[j]+M-w;}}
    void insert(vector<U>v,int start=0){for(int i=start;i<c;i++)if(v[i]){int z=val(v[i]);if(z<e[i]){U q=inv(v[i]/pow[z]);for(int j=i;j<c;j++)v[j]=mod(W(v[j])*q);assert(v[i]==pow[z]);swap(v,r[i]);e[i]=z;jobs.emplace_back(i,++ver[i]);if(z){vector<U>w(c);bool nz=false;U scale=M/pow[z];for(int j=i+1;j<c;j++){w[j]=mod(W(r[i][j])*scale);nz|=w[j]!=0;}if(nz)pending.push_back(move(w));}}assert(v[i]%pow[e[i]]==0);sub(v,r[i],v[i]/pow[e[i]],i);}}
    void close(){insert(vector<U>(c,1));while(!jobs.empty()||!pending.empty()){while(!pending.empty()){auto v=move(pending.front());pending.pop_front();insert(move(v));}if(jobs.empty())continue;auto[i,v]=jobs.front();jobs.pop_front();if(v!=ver[i])continue;auto b=r[i];for(auto& y:Y){vector<U>w(c);for(int j=i+1;j<c;j++)w[j]=mul(b[j],y[j]-y[i]);insert(move(w),i+1);}}}
    vector<uint8_t> coord(vector<U>v){vector<uint8_t>a(c);for(int i=0;i<c;i++)if(v[i]){assert(v[i]%pow[e[i]]==0);U q=v[i]/pow[e[i]];a[i]=q%p;sub(v,r[i],q,i);}return a;}
    pair<vector<int>,vector<int>> graded(){vector<vector<vector<uint8_t>>> spaces;vector<vector<U>>prev{vector<U>(c,1)};Rank total(c);vector<int> h;for(int d=0;d<=K;d++){Rank rank(c);vector<vector<uint8_t>>cur;vector<vector<U>>reps;if(!d){auto a=coord(prev[0]);assert(rank.insert(a));total.insert(a);cur.push_back(a);reps=prev;}else for(auto&b:prev)for(auto&y:Y){vector<U>v(c);for(int j=0;j<c;j++)v[j]=mul(b[j],y[j]);auto a=coord(v);if(rank.insert(a)){total.insert(a);cur.push_back(move(a));reps.push_back(move(v));}}h.push_back(rank.n);spaces.push_back(move(cur));prev.swap(reps);if(prev.empty())break;}assert(total.n==c);auto q=h;if(accumulate(h.begin(),h.end(),0)>c)for(int d=0;d<(int)spaces.size();d++){Rank rest(c);for(int j=0;j<(int)spaces.size();j++)if(j!=d)for(auto&a:spaces[j])rest.insert(a);q[d]=c-rest.n;}return{h,q};}
};
string wordstr(W w,int n){string s(n,'0');for(int i=n-1;i>=0;i--){s[i]=char('0'+w%p);w/=p;}return s;}
int main(int argc,char**argv){assert(argc==3||argc==4);p=atoi(argv[1]);int maxn=atoi(argv[2]),minn=argc==4?atoi(argv[3]):1;assert(p>=2&&p<=7&&maxn<MAX);vector<State>s(1);W I0=1,I1=1;for(int n=1;n<=maxn;n++){s=nextlevel(s,n);if(n>=2){W t=I1+(n-1)*I0;I0=I1;I1=t;}assert(s.size()==I1);if(n<minn)continue;double start=omp_get_wtime();sort(s.begin(),s.end(),[](const State&a,const State&b){return a.word!=b.word?a.word<b.word:a.b<b.b;});vector<pair<int,int>> groups;for(int i=0;i<(int)s.size();){int k=i+1;while(k<(int)s.size()&&s[k].word==s[i].word)k++;groups.emplace_back(i,k);i=k;}W def=0,mix=0,nontriv=0;int maxc=0,maxK=0,bad=0;
    #pragma omp parallel for schedule(dynamic,64) reduction(+:def,mix,nontriv,bad) reduction(max:maxc,maxK)
    for(int si=0;si<(int)groups.size();si++){auto[i,k]=groups[si];int c=k-i;maxc=max(maxc,c);if(c==1)continue;nontriv++;int K=getK(s.data()+i,c,n);maxK=max(maxK,K);Order o(s.data()+i,c,n,K);o.close();auto[h,q]=o.graded();mix+=accumulate(h.begin(),h.end(),0)-c;vector<int> H(K+1);H[0]=1;for(int a=i;a<k;a++)for(int b=a;b<k;b++)if(s[a].sh==s[b].sh){int d=s[a].deg+s[b].deg;if(d>0&&d%2==0&&d/2<=K)H[d/2]++;}int ub=0;for(int d=0;d<(int)q.size();d++)ub+=min(q[d],H[d]);assert(ub<=c);def+=c-ub;if(ub<c){bad++;
        #pragma omp critical
        {cout<<"BAD p="<<p<<" n="<<n<<" word="<<wordstr(s[i].word,n)<<" c="<<c<<" upper="<<ub<<" h=";for(int x:h)cout<<x<<",";cout<<" H=";for(int x:H)cout<<x<<",";cout<<endl;}}}
    cout<<"DONE p="<<p<<" n="<<n<<" points="<<s.size()<<" sectors="<<groups.size()<<" nontrivial="<<nontriv<<" maxc="<<maxc<<" maxK="<<maxK<<" mixed="<<mix<<" bad="<<bad<<" defect="<<def<<" sec="<<omp_get_wtime()-start<<endl;
}}
