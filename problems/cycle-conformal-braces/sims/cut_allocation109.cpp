// Exact finite degree-profile allocation checker for k=10..15, delta>=k+2.
// The only unresolved profiles are printed for the Python relative-cyclability checker.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <tuple>
#include <vector>
using namespace std;
using ll=long long;
using Pair=pair<int,int>;
struct Profile { vector<Pair> p; array<int,2> h; };
vector<Pair> types(int c,int delta,int cap){
 vector<Pair> vs,ms;
 for(int f=2;f<=cap;++f)for(int r=1;r<=cap;++r)if(f+r>=c+delta||f==cap||r==cap)vs.emplace_back(f,r);
 for(auto p:vs){bool minimal=true;for(auto q:vs)if(p!=q&&(p.second==1)==(q.second==1)&&q.first<=p.first&&q.second<=p.second){minimal=false;break;}if(minimal)ms.push_back(p);}return ms;
}
void rec(vector<Profile>&out,const vector<Pair>&ts,vector<Pair>&p,int n,int lo){
 if((int)p.size()==n){array<int,2> h{};for(int e=0;e<2;++e)for(int j=1;j<=n;++j){int count=0;for(auto x:p)count+=(e?x.second:x.first)>=j+1;if(count>=j)h[e]=j;}out.push_back({p,h});return;}
 for(int i=lo;i<(int)ts.size();++i){p.push_back(ts[i]);rec(out,ts,p,n,i);p.pop_back();}
}
using Groups=map<array<int,2>,vector<Profile>>;
Groups groups(int c,int delta,int cap){vector<Profile> v;vector<Pair> p;rec(v,types(c,delta,cap),p,c,0);Groups g;for(auto &a:v)g[a.h].push_back(move(a));return g;}
struct Mode {int need,degree;};
vector<Mode> modes(int j,int eps){if(j<=2)return {{0,1000}};vector<Mode> out{{j+1-2*eps,j+1}};if(j>=4)out.push_back({max(2*j-1,j+4)-2*eps-j,j+2});return out;}
int need(int j,int eps){int t=1000;for(auto m:modes(j,eps))t=min(t,m.need);return t;}
bool generic(int k,int g,array<int,2> a,array<int,2> b){
 if(a[0]>=k-g+1||b[0]>=g+1||a[1]>=g+1||b[1]>=k-g+1)return true;
 for(int o=0;o<2;++o){int p=o?a[0]:b[0],q=o?b[1]:a[1],t=o?k-g:g;for(int j=max(0,t-q);j<=min(p,t);++j)if(need(j,1)+need(t-j,0)<=k-t-2)return true;}return false;
}
// All retained endpoints have required degree; unused labels are partitioned.
bool route(const Profile&A,const Profile&B,int k,int g){
 for(int o=0;o<2;++o){const auto&F=o?A:B;const auto&R=o?B:A;int t=o?k-g:g;int u=k-t-2;
  for(int j=max(0,t-R.h[1]);j<=min(t,F.h[0]);++j){int l=t-j;
   int nf=count_if(F.p.begin(),F.p.end(),[&](Pair p){return p.first>=j+1;});
   int nr=count_if(R.p.begin(),R.p.end(),[&](Pair p){return p.second>=l+1;});
   vector<tuple<int,int,bool>> p;for(auto v:F.p)p.emplace_back(v.first,v.second,true);for(auto v:R.p)p.emplace_back(v.first,v.second,false);
   for(auto mf:modes(j,1))for(auto mr:modes(l,0)){
    if(mf.need+mr.need>u+4)continue;
    for(int x=0;x<k;++x)for(int y=x+1;y<k;++y){auto [fx,rx,cx]=p[x];auto [fy,ry,cy]=p[y];
     if(nf-int(cx&&fx>=j+1)-int(cy&&fy>=j+1)<j)continue;
     if(nr-int(!cx&&rx>=l+1)-int(!cy&&ry>=l+1)<l)continue;
     int ef=(fx>=mf.degree)+(fy>=mf.degree),er=(rx>=mr.degree)+(ry>=mr.degree);
     if(max(0,mf.need-ef)+max(0,mr.need-er)<=u)return true;
    }
   }
  }
 }
 return false;
}
int main(int argc,char**argv){int k=argc>1?atoi(argv[1]):12,delta=argc>2?atoi(argv[2]):3;ll sum=0,bad=0;for(int a=0;a<=k/2;++a){auto A=groups(a,delta,k/2+3),B=groups(k-a,delta,k/2+3);for(int g=k/2;g<=(k+1)/2;++g){ll n=0,ng=0,nr=0,nb=0;for(auto &[ha,pa]:A)for(auto &[hb,pb]:B){ll m=(ll)pa.size()*pb.size();n+=m;if(generic(k,g,ha,hb)){ng+=m;continue;}for(auto &x:pa)for(auto &y:pb){if(route(x,y,k,g)){++nr;continue;}++nb;if(true){cout<<"RESIDUAL "<<k<<" "<<a<<" "<<g;for(auto p:x.p)cout<<" "<<p.first<<" "<<p.second;for(auto p:y.p)cout<<" "<<p.first<<" "<<p.second;cout<<"\n";}}}sum+=n;bad+=nb;cout<<"k="<<k<<" delta="<<delta<<" a="<<a<<" g="<<g<<" total="<<n<<" generic="<<ng<<" endpoints="<<nr<<" fail="<<nb<<endl;}}cout<<"TOTAL "<<sum<<" FAIL "<<bad<<endl;}
