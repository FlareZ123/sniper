#include <algorithm>
#include <cassert>
#include <cstdlib>
#include <iostream>
#include <map>
#include <numeric>
#include <vector>
using namespace std;
using P=pair<int,int>;
int C2(int x){return x*(x-1)/2;}
int hh(P x){return x.first+(x==P{2,4});}
struct Prof {vector<P> a; int Q,S,z,p,d,c,B,big,mx,dirty; vector<int> gain;};
void gen(int k,int m,int rem,int n,P last,int Q,int pairbudget,vector<P>& a,vector<Prof>& out){
 int Qmax=min(3*k,(C2(m)+3*k)/2);
 if(n==0){if(rem==0&&pairbudget<=C2(k)&&Q<=Qmax){Prof p{a,Q,C2(m)-2*Q+3*k,0,0,0,0,0,0,0,0,{}};for(auto [w,q]:a){p.p+=w==2&&q==4;p.d+=w==2&&q>4;p.c+=w>=3;if(w>=3)p.B+=w/2;if(w>=4)p.big+=w/2;p.mx=max(p.mx,q);p.dirty+=min(w,q-2*w-(w==1));}int cap=C2(k-m)-k;cap=max(0,cap);p.gain.assign(cap+1,0);for(P x:a){int weight=hh(x),gain=2*x.second-weight-1;for(int t=cap;t>=weight;--t)p.gain[t]=max(p.gain[t],p.gain[t-weight]+gain);}out.push_back(move(p));}return;}
 if(Q+2*rem>Qmax||rem<n||pairbudget>C2(k))return;
 for(int w=last.first;w<=rem-n+1;++w)for(int q=max({3,2*w,w==last.first?last.second:0});q<=min(k,Qmax-Q-2*(rem-w));++q){a.push_back({w,q});gen(k,m,rem-w,n-1,{w,q},Q+q,pairbudget+C2(q),a,out);a.pop_back();}
}
vector<Prof> variants(const vector<Prof>& p,int k,int m,int slack){vector<Prof> r;for(auto a:p)for(int z=0;z<=min({a.S,3*k-a.Q,slack});++z){if(a.Q-2*k+z<0||3*k-a.Q-2*z<0)continue;int zz=0;for(auto [w,q]:a.a)zz+=max(0,q-m+1);if(zz>z)continue;a.z=z;r.push_back(a);}return r;}
int cost(int p,const Prof& b){if(p>b.B+b.d)return 1000000;int t=max(0,p-b.c);return t+max(0,t-b.d);}
struct E{int j,c,d,v;};
bool dfs(int pos,int m,int n,const Prof& a,const Prof& b,const vector<vector<E>>& es,const vector<int>& order,const vector<int>& req,unsigned req2,unsigned used,int s,int t,int gain,int need,const vector<int>& suf){
 if(gain+suf[pos]<need)return false;
 if(pos==m)return (req2&~used)==0 && gain>=need;
 if(__builtin_popcount(req2&~used)>m-pos)return false;
 int i=order[pos];
 if(!req[i]&&dfs(pos+1,m,n,a,b,es,order,req,req2,used,s,t,gain,need,suf))return true;
 P prev={-1,-1};
 for(auto e:es[i]){int j=e.j;if((used>>j&1))continue;if(b.a[j]==prev)continue;prev=b.a[j];if(s+e.c>a.S||t+e.d>b.S)continue;if(dfs(pos+1,m,n,a,b,es,order,req,req2,used|1u<<j,s+e.c,t+e.d,gain+e.v,need,suf))return true;}
 return false;
}
bool compatible(const Prof& a,const Prof& b,int k,int m,int n){
 int need=2*(a.Q+b.Q)-3*k-a.z-b.z-m*n;
 assert(b.S<(int)a.gain.size()&&a.S<(int)b.gain.size());
 if(need>min(a.gain[b.S],b.gain[a.S]))return false;
 vector<int> req(m);unsigned req2=0;
 for(int i=0;i<m;++i)req[i]=2*a.a[i].second>n+b.z;
 for(int j=0;j<n;++j)if(2*b.a[j].second>m+a.z)req2|=1u<<j;
 if(need<=0&&!req2&&none_of(req.begin(),req.end(),[](int v){return v;}))return true;
 int mand1=0,mand2=0;
 for(int i=0;i<m;++i)if(req[i])mand1+=hh(a.a[i]);
 for(int j=0;j<n;++j)if(req2>>j&1)mand2+=hh(b.a[j]);
 if(mand1>b.S||mand2>a.S)return false;
 vector<vector<E>> es(m);unsigned coverage=0;
 for(int i=0;i<m;++i){auto[w,q]=a.a[i];for(int j=0;j<n;++j){auto[v,r]=b.a[j];int l=max(2*q+hh(b.a[j]),2*r+hh(a.a[i]));if(l>min(q+m-1+a.z,r+n-1+b.z)||l-2*q>a.S||l-2*r>b.S)continue;es[i].push_back({j,l-2*q,l-2*r,2*q+2*r-l-1});coverage|=1u<<j;}if(req[i]&&es[i].empty())return false;}
 if(req2&~coverage)return false;
 vector<int> order(m);iota(order.begin(),order.end(),0);sort(order.begin(),order.end(),[&](int i,int j){return make_pair(!req[i],es[i].size())<make_pair(!req[j],es[j].size());});
 vector<int> suf(m+1,0);for(int pos=m-1;pos>=0;--pos){int best=0;for(auto e:es[order[pos]])best=max(best,e.v);suf[pos]=suf[pos+1]+best;}
 return dfs(0,m,n,a,b,es,order,req,req2,0,0,0,0,need,suf);
}
bool route_excludes(const Prof& a,const Prof& b,int k,int m,int n,int sl){
 int oo=min(a.dirty-a.z,b.dirty-b.z);
 int a1=count_if(a.a.begin(),a.a.end(),[](P x){return x.first==1;}),b1=count_if(b.a.begin(),b.a.end(),[](P x){return x.first==1;});
 if(oo<max(a1,b1))return true;
 int lose=a.B+b.B-max(0,a.p+b.p-a.big-b.big-(sl-a.z-b.z));
 assert(oo>=0&&lose>=0);
 int W=k+2*oo+lose;
 return 2*k-m-n+(4*W-3)/3<=3*(k-1);
}
vector<int> maxdirty(const Prof& p,int k){
 vector<int> dp(k+1,-1000);dp[0]=0;
 for(auto [w,q]:p.a){vector<int> next(k+1,-1000);for(int u=(w==1);u<=w&&u<=q-2*w;++u){int d=min(w,q-2*w-u);for(int t=0;t+u<=k;++t)if(dp[t]>=0)next[t+u]=max(next[t+u],dp[t]+d);}dp.swap(next);}return dp;
}
struct Shape{int a=0,d=0,c=0,cn=0;};
Shape shape(const Prof& p){Shape r;for(auto [w,q]:p.a){r.a+=w==1;r.d+=w==2;r.c+=w==3;r.cn+=(w==3&&q>6);}return r;}
bool arithmetic_compatible(const Prof& a,const Prof& b,int k,int m,int n,int sl){
 auto A=shape(a),B=shape(b);auto da=maxdirty(a,k),db=maxdirty(b,k);
 for(int u=A.a;u<=k;++u)if(da[u]>=0)for(int v=B.a;v<=k;++v)if(db[v]>=0){
   int dx=k-2*m+u-v-b.z,dy=k-2*n+v-u-a.z;
   if(dx<0||dy<0)continue;
   int oo=min(da[u]-a.z,db[v]-b.z);
   if(oo<max(u,v))continue;
   int pa=max(a.p,A.d+2*A.a-u-oo),pb=max(b.p,B.d+2*B.a-v-oo);
   if(pa>b.B+min(b.d,dy)||pb>a.B+min(a.d,dx))continue;
   int ja=max({0,b.p-a.big-dx,pb-a.big-A.cn-dx});
   int jb=max({0,a.p-b.big-dy,pa-b.big-B.cn-dy});
   if(ja>A.c||jb>B.c)continue;
   int lose=a.B+b.B-ja-jb;assert(lose>=0);
   int W=k+2*oo+lose;
   if(2*k-m-n+(4*W-3)/3<=3*(k-1))continue;
   return true;
 }
 return false;
}
int main(int argc,char**argv){for(int arg=1;arg<argc;++arg){int k=stoi(argv[arg]);assert(k<32);int lo=1;while(C2(lo)<k)++lo;int mf=getenv("M")?atoi(getenv("M")):0,nf=getenv("N")?atoi(getenv("N")):0;map<int,vector<Prof>> ps;cout<<"k="<<k<<" raw";for(int m=lo;m<=k-lo;++m){if(mf&&nf&&m!=mf&&m!=nf)continue;vector<P> tmp;gen(k,m,k,m,{1,0},0,0,tmp,ps[m]);cout<<" "<<m<<":"<<ps[m].size();}cout<<endl;long long total=0;for(int m=lo;m<=k-lo;++m)for(int n=m;n<=k-m;++n){if((mf&&m!=mf)||(nf&&n!=nf))continue;int sl=2*(k-m-n);auto a=variants(ps[m],k,m,sl),b=variants(ps[n],k,n,sl);long long screened=0,cnt=0;for(size_t i=0;i<a.size();++i)for(size_t j=(m==n?i:0);j<b.size();++j){if(max(a[i].mx,b[j].mx)<=5||cost(a[i].p,b[j])+cost(b[j].p,a[i])+a[i].z+b[j].z>sl||route_excludes(a[i],b[j],k,m,n,sl))continue;++screened;if(compatible(a[i],b[j],k,m,n)&&arithmetic_compatible(a[i],b[j],k,m,n,sl)){++cnt;if(total+cnt<=100){cout<<"SURV ";for(auto[w,q]:a[i].a)cout<<w<<","<<q<<" ";cout<<" z="<<a[i].z<<" | ";for(auto[w,q]:b[j].a)cout<<w<<","<<q<<" ";cout<<" z="<<b[j].z<<endl;}}}total+=cnt;cout<<m<<","<<n<<" vars="<<a.size()<<","<<b.size()<<" screened="<<screened<<" survivors="<<cnt<<endl;}cout<<"TOTAL "<<total<<endl;}}
