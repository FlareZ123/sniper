#include <algorithm>
#include <cassert>
#include <iostream>
#include <map>
#include <numeric>
#include <vector>
using namespace std;
using P=pair<int,int>;
int C2(int x){return x*(x-1)/2;}
struct Prof {vector<P> a; int Q,S,z,p,d,c,B,mx;};
void gen(int k,int m,int rem,int n,P last,int Q,int pairbudget,vector<P>& a,vector<Prof>& out){
 int Qmax=min(3*k,(C2(m)+3*k)/2);
 if(n==0){if(rem==0&&pairbudget<=C2(k)&&Q<=Qmax){Prof p{a,Q,C2(m)-2*Q+3*k,0,0,0,0,0,0};for(auto [w,q]:a){p.p+=w==2&&q==4;p.d+=w==2&&q>4;p.c+=w>=3;if(w>=3)p.B+=w/2;p.mx=max(p.mx,q);}out.push_back(p);}return;}
 if(Q+2*rem>Qmax||rem<n||pairbudget>C2(k))return;
 for(int w=last.first;w<=rem-n+1;++w)for(int q=max({3,2*w,w==last.first?last.second:0});q<=min(k,Qmax-Q-2*(rem-w));++q){a.push_back({w,q});gen(k,m,rem-w,n-1,{w,q},Q+q,pairbudget+C2(q),a,out);a.pop_back();}
}
vector<Prof> variants(const vector<Prof>& p,int k,int m,int slack){vector<Prof> r;for(auto a:p)for(int z=0;z<=min({a.S,3*k-a.Q,slack});++z){if(a.Q-2*k+z<0||3*k-a.Q-2*z<0)continue;int zz=0;for(auto [w,q]:a.a)zz+=max(0,q-m+1);if(zz>z)continue;a.z=z;r.push_back(a);}return r;}
int cost(int p,const Prof& b){if(p>b.B+b.d)return 1000000;int t=max(0,p-b.c);return t+max(0,t-b.d);}
struct E{int j,c,d,v;};
bool dfs(int pos,int m,int n,const Prof& a,const Prof& b,const vector<vector<E>>& es,const vector<int>& order,const vector<int>& req,unsigned req2,unsigned used,int s,int t,int gain,int need){
 if(pos==m)return (req2&~used)==0 && gain>=need;
 int i=order[pos];
 if(!req[i]&&dfs(pos+1,m,n,a,b,es,order,req,req2,used,s,t,gain,need))return true;
 P prev={-1,-1};
 for(auto e:es[i]){int j=e.j;if((used>>j&1))continue;if(b.a[j]==prev)continue;prev=b.a[j];if(s+e.c>a.S||t+e.d>b.S)continue;if(dfs(pos+1,m,n,a,b,es,order,req,req2,used|1u<<j,s+e.c,t+e.d,gain+e.v,need))return true;}
 return false;
}
bool compatible(const Prof& a,const Prof& b,int m,int n){
 vector<int> req(m);unsigned req2=0;
 for(int i=0;i<m;++i)req[i]=2*a.a[i].second>n+b.z;
 for(int j=0;j<n;++j)if(2*b.a[j].second>m+a.z)req2|=1u<<j;
 int need=2*(a.Q+b.Q)-3*accumulate(a.a.begin(),a.a.end(),0,[](int t,P p){return t+p.first;})-a.z-b.z-m*n;
 if(need<=0&&!req2&&none_of(req.begin(),req.end(),[](int v){return v;}))return true;
 vector<vector<E>> es(m);unsigned coverage=0;
 for(int i=0;i<m;++i){auto[w,q]=a.a[i];for(int j=0;j<n;++j){auto[v,r]=b.a[j];int l=max(2*q+v+(v==2&&r==4),2*r+w+(w==2&&q==4));if(l>min(q+m-1+a.z,r+n-1+b.z)||l-2*q>a.S||l-2*r>b.S)continue;es[i].push_back({j,l-2*q,l-2*r,2*q+2*r-l-1});coverage|=1u<<j;}if(req[i]&&es[i].empty())return false;}
 if(req2&~coverage)return false;
 vector<int> order(m);iota(order.begin(),order.end(),0);sort(order.begin(),order.end(),[&](int i,int j){return make_pair(!req[i],es[i].size())<make_pair(!req[j],es[j].size());});
 return dfs(0,m,n,a,b,es,order,req,req2,0,0,0,0,need);
}
int big(const Prof& a){int r=0;for(auto [w,q]:a.a)if(w>=4)r+=w/2;return r;}
bool route_excludes(const Prof& a,const Prof& b,int k,int m,int n,int sl){
 int oo=min({k,a.Q-2*k,b.Q-2*k});
 int lose=a.B+b.B-max(0,a.p+b.p-big(a)-big(b)-(sl-a.z-b.z));
 assert(oo>=0&&lose>=0);
 int W=k+2*oo+lose;
 return 2*k-m-n+(4*W-3)/3<=3*(k-1);
}
int main(int argc,char**argv){for(int arg=1;arg<argc;++arg){int k=stoi(argv[arg]);assert(k<32);int lo=1;while(C2(lo)<k)++lo;map<int,vector<Prof>> ps;cout<<"k="<<k<<" raw";for(int m=lo;m<=k-lo;++m){vector<P> tmp;gen(k,m,k,m,{1,0},0,0,tmp,ps[m]);cout<<" "<<m<<":"<<ps[m].size();}cout<<endl;long long total=0;for(int m=lo;m<=k-lo;++m)for(int n=m;n<=k-m;++n){int sl=2*(k-m-n);auto a=variants(ps[m],k,m,sl),b=variants(ps[n],k,n,sl);long long screened=0,cnt=0;for(size_t i=0;i<a.size();++i)for(size_t j=(m==n?i:0);j<b.size();++j){if(max(a[i].mx,b[j].mx)<=5||cost(a[i].p,b[j])+cost(b[j].p,a[i])+a[i].z+b[j].z>sl||route_excludes(a[i],b[j],k,m,n,sl))continue;++screened;if(compatible(a[i],b[j],m,n)){++cnt;if(total+cnt<=12){cout<<"SURV ";for(auto[w,q]:a[i].a)cout<<w<<","<<q<<" ";cout<<" z="<<a[i].z<<" | ";for(auto[w,q]:b[j].a)cout<<w<<","<<q<<" ";cout<<" z="<<b[j].z<<endl;}}}total+=cnt;cout<<m<<","<<n<<" vars="<<a.size()<<","<<b.size()<<" screened="<<screened<<" survivors="<<cnt<<endl;}cout<<"TOTAL "<<total<<endl;}}
