#include <algorithm>
#include <array>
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
struct Prof {vector<P> a; int Q,S,z,p,d,c,B,big,mx,dirty,a1,t2,c3,cn,freeU,maxU,oneU; vector<int> gain;};
void gen(int k,int m,int rem,int n,P last,int Q,int pairbudget,vector<P>& a,vector<Prof>& out){
 int Qmax=min(3*k,(C2(m)+3*k)/2);
 if(n==0){if(rem==0&&pairbudget<=C2(k)&&Q<=Qmax){Prof p{};p.a=a;p.Q=Q;p.S=C2(m)-2*Q+3*k;for(auto [w,q]:a){p.p+=w==2&&q==4;p.d+=w==2&&q>4;p.c+=w>=3;if(w>=3)p.B+=w/2;if(w>=4)p.big+=w/2;p.mx=max(p.mx,q);p.dirty+=min(w,q-2*w-(w==1));p.a1+=w==1;p.t2+=w==2;p.c3+=w==3;p.cn+=w==3&&q>6;p.freeU+=(w>=2?max(0,min(w,q-3*w)):0);p.maxU+=(w==1?1:min(w,q-2*w));p.oneU+=w==1||q>2*w;}int cap=C2(k-m)-k;cap=max(0,cap);p.gain.assign(cap+1,0);for(P x:a){int weight=hh(x),gain=2*x.second-weight-1;for(int t=cap;t>=weight;--t)p.gain[t]=max(p.gain[t],p.gain[t-weight]+gain);}out.push_back(move(p));}return;}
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
 int a1=a.a1,b1=b.a1;
 if(oo<max(a1,b1))return true;
 int lose=a.B+b.B-max(0,a.p+b.p-a.big-b.big-(sl-a.z-b.z));
 assert(oo>=0&&lose>=0);
 int W=k+2*oo+lose;
 return 2*k-m-n+(4*W-3)/3<=3*(k-1);
}
int dirty_at(const Prof& p,int u){return p.dirty-max(0,u-p.a1-p.freeU);}
bool arithmetic_compatible(const Prof& a,const Prof& b,int k,int m,int n,int sl){
 for(int u=a.a1;u<=a.maxU;++u)for(int v=b.a1;v<=b.maxU;++v){
   int dx=k-2*m+u-v-b.z,dy=k-2*n+v-u-a.z;
   if(dx<max(0,u-a.oneU)||dy<max(0,v-b.oneU))continue;
   int oo=min(dirty_at(a,u)-a.z,dirty_at(b,v)-b.z);
   if(oo<max(u,v))continue;
   int pa=max(a.p,a.t2+2*a.a1-u-oo),pb=max(b.p,b.t2+2*b.a1-v-oo);
   if(pa>b.B+min(b.d,dy)||pb>a.B+min(a.d,dx))continue;
   int ja=max({0,b.p-a.big-dx,pb-a.big-a.cn-dx});
   int jb=max({0,a.p-b.big-dy,pa-b.big-b.cn-dy});
   if(ja>a.c3||jb>b.c3)continue;
   int lose=a.B+b.B-ja-jb;assert(lose>=0);
   int W=k+2*oo+lose;
   if(2*k-m-n+(4*W-3)/3<=3*(k-1))continue;
   return true;
 }
 return false;
}
using State=array<int,13>;
const vector<State>& states(const vector<P>& profile){
 static map<vector<P>,vector<State>> cache;
 auto it=cache.find(profile);if(it!=cache.end())return it->second;
 vector<State> cur(1,State{});
 for(auto [w,q]:profile){
  vector<State> opt;
  for(int u=(w==1);u<=min(w,q-2*w);++u){int D=min(w,q-2*w-u);
   for(int h=0;h<=min({w-1,w+u-2,w-u});++h)for(int b=u;b<=min(w-h,u+D);++b){
    int p=(w==2&&u==0&&b==0),R=(w==2&&u>0&&h==0&&b==u),cs=w>=3?(w-h)/2:R;
    int loss=w>=3?(w-b)/2:0,cb=(w==3&&w+u-2-h==0&&loss)?0:cs,two=max(0,2*h-w);
    opt.push_back({u,h,b,D,p,R,cs,cb,loss,two,w>=3?b-u:0,int(w==3&&b>0),w>=3?(w-(b-u))/2:R});
   }
  }
  vector<State> next;for(const auto& a:cur)for(const auto& b:opt){State c;for(int i=0;i<13;++i)c[i]=a[i]+b[i];next.push_back(c);}
  sort(next.begin(),next.end());next.erase(unique(next.begin(),next.end()),next.end());cur=move(next);
 }
 return cache.emplace(profile,move(cur)).first->second;
}
bool local_compatible(const Prof& a,const Prof& b,int k,int m,int n){
 const auto& sa=states(a.a);const auto& sb=states(b.a);
 vector<vector<const State*>> by(k+1);for(const auto& s:sb)by[s[2]].push_back(&s);
 for(auto [u,h,o,D,Px,R,cs,cb,l,two,bo,nt,cap]:sa){
  if(o>D-a.z||h< b.a1+b.z)continue;
  for(const State* ptr:by[o]){auto [v,g,ob,E,Py,T,ct,cc,L,two2,BO,NT,CAP]=*ptr;
   if(g<u+a.z||h<v+b.z)continue;
   if(D<max(o-u+g,o+a.z+two2)||E<max(o-v+h,o+b.z+two))continue;
   if(Px>CAP||Py>cap||a.p>ct||b.p>cs)continue;
   int j=max({0,Py-a.big-nt-R,b.p-cb}),j2=max({0,Px-b.big-NT-T,a.p-cc});
   if(j>l||j2>L)continue;
   int lost=l+L-j-j2,W=k+2*o+lost,r=max(0,o-u-v-bo-BO);
   if(2*k-m-n-r+(4*W-3)/3-int(W>k&&(W%3!=2||W>2*k))<=3*(k-1))continue;
   return true;
  }
 }
 return false;
}

vector<int> key(const Prof& p){return {p.z,p.p,p.d,p.c,p.B,p.big,p.mx<=5,p.dirty,p.a1,p.t2,p.c3,p.cn,p.freeU,p.maxU,p.oneU};}
vector<vector<int>> groups(const vector<Prof>& a){map<vector<int>,vector<int>> mp;for(int i=0;i<(int)a.size();++i)if(a[i].dirty-a[i].z>=a[i].a1)mp[key(a[i])].push_back(i);vector<vector<int>> g;for(auto& x:mp)g.push_back(move(x.second));return g;}
int main(int argc,char**argv){for(int arg=1;arg<argc;++arg){int k=stoi(argv[arg]);assert(k<32);int lo=1;while(C2(lo)<k)++lo;int mf=getenv("M")?atoi(getenv("M")):0,nf=getenv("N")?atoi(getenv("N")):0;map<int,vector<Prof>> ps;cout<<"k="<<k<<" raw";for(int m=lo;m<=k-lo;++m){if(mf&&nf&&m!=mf&&m!=nf)continue;if(mf&&!nf&&(m<mf||m>k-mf))continue;vector<P> tmp;gen(k,m,k,m,{1,0},0,0,tmp,ps[m]);cout<<" "<<m<<":"<<ps[m].size();}cout<<endl;int shard=getenv("SHARD")?atoi(getenv("SHARD")):0,ns=getenv("NSHARDS")?atoi(getenv("NSHARDS")):1;assert(ns>=1&&shard>=0&&shard<ns);long long total=0;for(int m=lo;m<=k-lo;++m)for(int n=m;n<=k-m;++n){if((mf&&m!=mf)||(nf&&n!=nf))continue;int sl=2*(k-m-n);auto a=variants(ps[m],k,m,sl),b=variants(ps[n],k,n,sl);auto ga=groups(a),gb=groups(b);long long screened=0,cnt=0,groupcnt=0,localtested=0;for(size_t i=shard;i<ga.size();i+=ns)for(size_t j=(m==n?i:0);j<gb.size();++j){const Prof& A=a[ga[i][0]];const Prof& B=b[gb[j][0]];if(max(A.mx,B.mx)<=5||cost(A.p,B)+cost(B.p,A)+A.z+B.z>sl||route_excludes(A,B,k,m,n,sl)||!arithmetic_compatible(A,B,k,m,n,sl))continue;++groupcnt;for(size_t ii=0;ii<ga[i].size();++ii)for(size_t jj=(m==n&&i==j?ii:0);jj<gb[j].size();++jj){const Prof& x=a[ga[i][ii]];const Prof& y=b[gb[j][jj]];++screened;if(compatible(x,y,k,m,n)){++localtested;if(!local_compatible(x,y,k,m,n))continue;++cnt;if(total+cnt<=100){cout<<"SURV ";for(auto[w,q]:x.a)cout<<w<<","<<q<<" ";cout<<" z="<<x.z<<" | ";for(auto[w,q]:y.a)cout<<w<<","<<q<<" ";cout<<" z="<<y.z<<endl;}}}}total+=cnt;cout<<m<<","<<n<<" vars="<<a.size()<<","<<b.size()<<" groups="<<ga.size()<<","<<gb.size()<<" compatible_groups="<<groupcnt<<" screened="<<screened<<" localtested="<<localtested<<" shard="<<shard<<"/"<<ns<<" survivors="<<cnt<<endl;}cout<<"TOTAL "<<total<<endl;}}
