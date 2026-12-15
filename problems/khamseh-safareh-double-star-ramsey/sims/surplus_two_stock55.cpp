// Exact comparison-stock certificate. C++17; all calculations integral.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdlib>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <vector>
using namespace std; using L=long long;
using V=array<L,4>; using W=array<L,6>;
struct Var{V v;int cap;};
int n,t,m,klo,khi; vector<int> targets;
L bound[8]={},bad[8]={},profiles=0,hcount=0;
V add(V a,const V&b){for(int i=0;i<4;i++)a[i]+=b[i];return a;}
L dot(V a,V b){L s=0;for(int i=0;i<4;i++)s+=a[i]*b[i];return s;}
L d2(V a,V b){return a[0]*b[1]-a[1]*b[0];}
L d3(L a,L b,L c,L d,L e,L f,L g,L h,L i){return a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g);}
V cross3(V a,V b){return {a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],d2(a,b),0};}
V cross4(V a,V b,V c){V r{};for(int j=0;j<4;j++){int q[3],u=0;for(int i=0;i<4;i++)if(i!=j)q[u++]=i;int x=q[0],y=q[1],z=q[2];r[j]=d3(a[x],a[y],a[z],b[x],b[y],b[z],c[x],c[y],c[z]);if(j%2)r[j]=-r[j];}return r;}
W wedge(V a,V b){return {a[0]*b[1]-a[1]*b[0],a[0]*b[2]-a[2]*b[0],a[0]*b[3]-a[3]*b[0],a[1]*b[2]-a[2]*b[1],a[1]*b[3]-a[3]*b[1],a[2]*b[3]-a[3]*b[2]};}
L pairw(W a,W b){return a[0]*b[5]-a[1]*b[4]+a[2]*b[3]+a[3]*b[2]-a[4]*b[1]+a[5]*b[0];}
V null4(W w,V h){return {w[3]*h[3]-w[4]*h[2]+w[5]*h[1],-(w[1]*h[3]-w[2]*h[2]+w[5]*h[0]),w[0]*h[3]-w[2]*h[1]+w[4]*h[0],-(w[0]*h[2]-w[1]*h[1]+w[3]*h[0])};}
template<class A> bool primitive(A& a){L g=0;for(L x:a)g=gcd(g,abs(x));if(!g)return false;for(L&x:a)x/=g;for(L x:a)if(x){if(x<0)for(L&y:a)y=-y;break;}return true;}
bool positive(V& v){if(!primitive(v))return false;for(int i=0;i<m;i++)if(v[i]<=0)return false;return true;}
vector<pair<V,int>> allsubs(const vector<Var>&a,int omit=-1){vector<pair<V,int>> s={{{},0}};for(int i=0;i<(int)a.size();i++)if(i!=omit){if(omit>=0){bool ge=true;for(int j=0;j<m;j++)ge&=a[i].v[j]>=a[omit].v[j];if(ge)continue;}for(int k=0;k<a[i].cap;k++){int N=s.size();for(int j=0;j<N;j++)s.push_back({add(s[j].first,a[i].v),s[j].second+1});}}return s;}
vector<V> subs(const vector<Var>&a,int omit=-1){set<V>s;for(auto [v,k]:allsubs(a,omit))if(k>=2)s.insert(v);return {s.begin(),s.end()};}
vector<V> hom(const vector<Var>&a){set<V> H;for(int j=m;j<n;j++)for(V z:subs(a,j)){V h{};for(int i=0;i<m;i++)h[i]=z[i]-a[j].v[i];if(*min_element(h.begin(),h.end())>=0||*max_element(h.begin(),h.end())<=0)continue;primitive(h);H.insert(h);}return {H.begin(),H.end()};}
void record(int k,L x){bound[k]=max(bound[k],x);bad[k]+=x>=157;}
L support(const vector<Var>&a,V w){L p=0,q=0;for(auto [v,c]:a){L z=dot(v,w);p+=c*max(0LL,z);q+=c*max(0LL,-z);}return max(p,q);}
vector<V> vertices3(const vector<Var>&a){set<V>out;for(int i=0;i<n;i++)for(int j=0;j<i;j++){V w=cross3(a[i].v,a[j].v);if(w==V{})continue;for(int k=0;k<n;k++)if(dot(w,a[k].v)==0){V u=cross3(w,a[k].v);if(u==V{})continue;for(int sw:{1,-1})for(int su:{1,-1})for(int sv:{1,-1}){V p{};for(auto [x,c]:a){L z=sw*dot(w,x);if(!z)z=su*dot(u,x);if(!z)z=sv*dot(a[k].v,x);assert(z);if(z>0)for(int l=0;l<3;l++)p[l]+=c*x[l];}out.insert(p);}}}return {out.begin(),out.end()};}
L exact3(const vector<Var>&a){auto v=vertices3(a);L b=0;for(int i=0;i<(int)v.size();i++)for(int j=0;j<i;j++)b=max(b,support(a,cross3(v[i],v[j])));return b;}
L checks=0,visited=0; int shard=0,shards=1;
void exact_h3(const vector<Var>&a,V h){map<V,int> rs;for(auto [v,k]:allsubs(a)){if(k>=2)rs[v]|=1;if(k>=3)rs[v]|=2;}vector<pair<V,int>> rows(rs.begin(),rs.end());int cap2=0;while(a[cap2].cap!=2)cap2++;vector<V> obj;if(cap2<3)obj.push_back({1,1,1,0});else for(int i=0;i<3;i++)for(int j=i+1;j<3;j++){V d=a[cap2].v;d[i]++;d[j]++;obj.push_back(d);}
 for(int i=0;i<(int)rows.size();i++)for(int j=0;j<i;j++){auto[p,fp]=rows[i];auto[q,fq]=rows[j];V u=cross3(q,h),v=cross3(h,p);L D=dot(h,cross3(p,q));if(abs(D)<157)continue;for(int T:{1,2})if(fp&T)for(int U:{1,2})if(fq&U){checks++;V z{};for(int l=0;l<3;l++)z[l]=(D>0?1:-1)*(T*u[l]+U*v[l]);L A=abs(D);if(*min_element(z.begin(),z.begin()+3)<=0)continue;bool ok=true;for(auto x:a)ok&=dot(x.v,z)<=A;if(!ok)continue;for(V d:obj){L S=dot(d,z);assert(S>=A||2501*(A-S)>16*A);}}}
}
void exact_h4(const vector<Var>&a,W h){map<V,int> rs;for(auto [v,k]:allsubs(a)){if(k>=2)rs[v]|=1;if(k>=3)rs[v]|=2;}vector<pair<V,int>> rows(rs.begin(),rs.end());int cap2=0;while(a[cap2].cap!=2)cap2++;vector<V> obj;for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)if(i!=cap2&&j!=cap2){V d=a[cap2].v;d[i]++;d[j]++;obj.push_back(d);}
 for(int i=0;i<(int)rows.size();i++)for(int j=0;j<i;j++){auto[p,fp]=rows[i];auto[q,fq]=rows[j];V u=null4(h,q),v=null4(h,p);L D=pairw(h,wedge(p,q));if(abs(D)<157)continue;for(int T:{1,2})if(fp&T)for(int U:{1,2})if(fq&U){checks++;V z{};for(int l=0;l<4;l++)z[l]=(D>0?1:-1)*(T*u[l]-U*v[l]);L A=abs(D);if(*min_element(z.begin(),z.end())<=0)continue;bool ok=true;for(auto x:a)ok&=dot(x.v,z)<=A;if(!ok)continue;for(V d:obj){L S=dot(d,z);assert(S>=A||2501*(A-S)>16*A);}}}
}
void eval(vector<Var>&a){if(visited++%shards!=shard)return;profiles++;auto H=hom(a);hcount+=H.size();V total{};for(auto x:a)for(int k=0;k<x.cap;k++)total=add(total,x.v);
 if(m==2){L S=0;for(int i=0;i<n;i++)for(int j=0;j<i;j++)S+=a[i].cap*a[j].cap*abs(d2(a[i].v,a[j].v));record(t,S);set<V> rays;for(V h:H){V r={-h[1],h[0],0,0};if(positive(r))rays.insert(r);}for(V r:rays)record(t+1,dot(total,r));return;}
 if(m==3){vector<pair<V,int>> cs;L S=0;for(int i=0;i<n;i++)for(int j=0;j<i;j++){V c=cross3(a[i].v,a[j].v);int w=a[i].cap*a[j].cap;cs.push_back({c,w});for(int k=0;k<j;k++)S+=w*a[k].cap*abs(dot(c,a[k].v));}
  if(klo<=t){L b=2*S;if(b>=157)b=exact3(a);record(t,b);}
  for(V h:H){L B=0;for(auto[c,w]:cs)B+=w*abs(dot(c,h));record(t+1,B);if(n==7&&B>=157)exact_h3(a,h);}
  for(int i=0;i<(int)H.size();i++)for(int j=0;j<i;j++){V r=cross3(H[i],H[j]);if(positive(r))record(t+2,dot(total,r));}
  return;}
 assert(m==4);vector<pair<W,int>> pairs;vector<pair<V,int>> triples;for(int i=0;i<n;i++)for(int j=0;j<i;j++){int w=a[i].cap*a[j].cap;pairs.push_back({wedge(a[i].v,a[j].v),w});for(int k=0;k<j;k++)triples.push_back({cross4(a[i].v,a[j].v,a[k].v),w*a[k].cap});}
 if(klo<=t+1)for(V h:H){L B=0;for(auto[c,w]:triples)B+=w*abs(dot(c,h));record(t+1,2*B);}
 set<W> wh;for(int i=0;i<(int)H.size();i++)for(int j=0;j<i;j++){W w=wedge(H[i],H[j]);if(!primitive(w)||!wh.insert(w).second)continue;L B=0;for(auto[c,p]:pairs)B+=p*abs(pairw(w,c));if(n==7){ // only subspaces admitting a strictly positive root vector matter
   int covered=0;int idx[4][4]={{0,0,1,2},{0,0,3,4},{1,3,0,5},{2,4,5,0}};for(int o=0;o<4;o++){int q[3],u=0;for(int l=0;l<4;l++)if(l!=o)q[u++]=l;L x=w[idx[q[1]][q[2]]],y=-w[idx[q[0]][q[2]]],z=w[idx[q[0]][q[1]]];if((x>=0&&y>=0&&z>=0)||(x<=0&&y<=0&&z<=0)){if(x)covered|=1<<q[0];if(y)covered|=1<<q[1];if(z)covered|=1<<q[2];}}if(covered!=15)continue;
  }record(t+2,B);if(n==7&&B>=157)exact_h4(a,w);for(V h:H){V r=null4(w,h);if(positive(r))record(t+3,dot(total,r));}}
}
void go(vector<Var>&a,int d){if(d==t){eval(a);return;}for(V z:subs(a)){a.push_back({z,targets[d]});go(a,d+1);a.pop_back();}}
int main(int argc,char**argv){if(const char* x=getenv("STOCK_SHARDS"))shards=atoi(x);if(const char* x=getenv("STOCK_SHARD"))shard=atoi(x);assert(shards>0&&shard>=0&&shard<shards);assert(argc>=5);t=stoi(argv[1]);klo=stoi(argv[2]);khi=stoi(argv[3]);vector<int>c;for(int i=4;i<argc;i++)c.push_back(stoi(argv[i]));n=c.size();m=n-t;assert(m>=2&&m<=4);sort(c.begin(),c.end());set<pair<vector<int>,vector<int>>>seen;do{vector<int>r(c.begin(),c.begin()+m);sort(r.begin(),r.end());targets=vector<int>(c.begin()+m,c.end());if(n==6&&t==2&&targets!=vector<int>{1,1})continue;if(n==7&&t==5&&r!=vector<int>{1,1})continue;if(const char* x=getenv("STOCK_CASE")){int which=atoi(x);int pos=0;while(c[pos]!=2)pos++;if((pos<m?0:pos-m+1)!=which)continue;}if(!seen.insert({r,targets}).second)continue;vector<Var>a;for(int j=0;j<m;j++){V v{};v[j]=1;a.push_back({v,r[j]});}go(a,0);}while(next_permutation(c.begin(),c.end()));cout<<"n="<<n<<" t="<<t<<" profiles="<<profiles<<" H="<<hcount<<" exact RHS="<<checks;for(int k=klo;k<=khi;k++)cout<<" k="<<k<<" max="<<bound[k]<<" bad="<<bad[k];cout<<endl;for(int k=klo;k<=khi;k++)if(!(n==7&&((t==4&&k==5)||(t==3&&k==5))))assert(bad[k]==0);}
