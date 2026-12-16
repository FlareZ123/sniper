#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <functional>
#include <iostream>
#include <cstring>
#include <map>
#include <set>
#include <tuple>
#include <vector>
using namespace std;
using I=int64_t;
I K(int n){I z[]={0,1,3,6,12,20,33,49,74,105,151,209,303,421,605};if(n<=14)return z[n];auto pow3=[](int k){I r=1;while(k--)r*=3;return r;};int k;if(n%3==0){k=(n-6)/3;return (121*pow3(k)+66*k-9)/4;}if(n%3==1){k=(n-10)/3;return (529*pow3(k)+66*k+31)/4;}k=(n-8)/3;return (253*pow3(k)+66*k+11)/4;}
I c2(int w){return I(w)*(w-1)/2;}
// max product of d choose2 factors, s linear factors, and u unused positive parts, exact mass m.
I memo[40][21][21][21];
I prod(int m,int d,int s,int u){if(m<d+s+u||m<0)return 0;if(d+s+u==0)return m==0?1:0;I &r=memo[m][d][s][u];if(r>=0)return r;r=0;if(d)for(int a=2;a<=m-(d+s+u-1);a++)r=max(r,c2(a)*prod(m-a,d-1,s,u));else if(s)for(int a=1;a<=m-(s+u-1);a++)r=max(r,I(a)*prod(m-a,0,s-1,u));else r=1;return r;}

struct Trade {int e,x,m;};
map<pair<int,int>,vector<Trade>> trcache;
I binomcap(int n,int k,I lim){if(k>n)return 0;k=min(k,n-k);I r=1;for(int j=1;j<=k;j++){r=r*(n-j+1)/j;if(r>lim)return lim+1;}return r;}
const vector<Trade>& trade(int a,int b){auto key=make_pair(a,b);auto it=trcache.find(key);if(it!=trcache.end())return it->second;vector<Trade> vals;
 if(a==1)vals.push_back({b,0,0});else if(b==1)for(int e=1;e<=a;e++)vals.push_back({e,e*(a-e),0});
 else if(a<=9&&binomcap((1<<a)+b-2,b,200000)<=200000){set<tuple<int,int,int>> out;vector<int> masks;function<void(int,int)> rec=[&](int left,int lo){if(!left){int E=0,X=0,M=0;for(int z:masks){int d=__builtin_popcount((unsigned)z);E+=d;X+=d*(a-d);}for(int i=0;i<a;i++)for(int j=i+1;j<a;j++){int u=0,v=0;for(int z:masks){u+=((z>>i&1)&&!(z>>j&1));v+=((z>>j&1)&&!(z>>i&1));}M+=u*v;}out.emplace(E,X,M);return;}for(int z=lo;z<(1<<a);z++){masks.push_back(z);rec(left-1,z);masks.pop_back();}};rec(b,1);for(auto [e,x,m]:out)vals.push_back({e,x,m});}
 else {for(int e=b;e<=a*b;e++){int q=e/b,r=e%b;int X=(b-r)*q*(a-q)+r*(q+1)*(a-q-1);int M=min<I>(c2(a)*(b*b/4),c2(b)*(a*a/4));vals.push_back({e,X,M});}}
 sort(vals.begin(),vals.end(),[](auto u,auto v){return tie(u.e,u.x,u.m)>tie(v.e,v.x,v.m);});vector<Trade> ans;for(auto u:vals){bool dom=false;for(auto v:ans)if(u.e<=v.e&&u.x<=v.x&&u.m<=v.m){dom=true;break;}if(!dom)ans.push_back(u);}return trcache.emplace(key,move(ans)).first->second;
}
struct Term{int i,j;};
struct Prof{array<uint8_t,40> w{};I score=0;};
struct Enum{
 int p,q,D;I gap;vector<Term> terms; vector<Prof> res; uint64_t nodes=0;array<uint8_t,40>w{}; bool stop=false;
 // suffix maximizing product of factors for each term and parity after a fixed prefix
 struct Counts{int a[2][3]{};};vector<vector<Counts>> cs;
 Enum(int p,int q,int D,I gap):p(p),q(q),D(D),gap(gap){for(int j=1;j<=D;j++)for(int i=0;i<=min(j,D-j);i++)terms.push_back({i,j});cs.resize(D+1,vector<Counts>(terms.size()));for(int l=0;l<=D;l++)for(size_t t=0;t<terms.size();t++)for(int k=l+1;k<=D;k++)cs[l][t].a[k%2][k<=terms[t].i?0:k<=terms[t].j?1:2]++;}
 I cap(int l,int x,int y){I z=1;I doub[41]{1},single[41]{1};for(int i=1;i<=l;i++){doub[i]=doub[i-1]*c2(w[i-1]);single[i]=single[i-1]*w[i-1];}I vals[500];assert(terms.size()<=500);for(size_t t=0;t<terms.size();t++){auto [i,j]=terms[t];int a=min(i,l),b=min(j,l);I h=doub[a]*(single[b]/single[a]);if(h){auto &c=cs[l][t];h*=prod(x,c.a[0][0],c.a[0][1],c.a[0][2]);h*=prod(y,c.a[1][0],c.a[1][1],c.a[1][2]);}vals[t]=h;z+=h;}if(z<gap)return z;
  int end=l==D?l-1:min(l-1,2);I ub=z;for(int t=1;t<=end;t++){int a=w[t-1],b=w[t];if(a==1)continue;I c0=1,E=0,X=0,M=0;for(size_t k=0;k<terms.size();k++){auto [i,j]=terms[k];I v=vals[k];if(!v)continue;if(j<=t)c0+=v;else if(i>=t+1){assert(c2(a)&&c2(b));M+=v/(c2(a)*c2(b));}else if(i==t){assert(c2(a));X+=v/(c2(a)*b);}else E+=v/(a*b);}I best=0;for(auto h:trade(a,b))best=max(best,E*h.e+X*h.x+M*h.m);ub=min(ub,c0+best);if(ub<gap)return ub;}return ub;
 }
 void rec(int l,int x,int y){nodes++;I ub=cap(l,x,y);if(ub<gap)return;if(l==D){assert(x==0&&y==0);res.push_back({w,ub});return;}int parity=(l+1)%2, rem=parity?y:x,slots=cs[l][0].a[parity][0]+cs[l][0].a[parity][1]+cs[l][0].a[parity][2];for(int a=1;a<=rem-slots+1;a++){if(slots==1&&a!=rem)continue;w[l]=a;rec(l+1,x-(parity?0:a),y-(parity?a:0));}}
 void run(){if(p-1<D/2||q<(D+1)/2)return;rec(0,p-1,q);}
};
// Compute prefix color masses including root. Endpoint color flip for odd diameter.
bool compatible(const Prof& a,const Prof&b,int p,int q,int D){int ap=1,aq=0,bp=1,bq=0;for(int l=1;l<D;l++)(l%2?bq:bp)+=b.w[l-1];for(int t=0;t<D;t++){if(D%2?ap+bq>p||aq+bp>q:ap+bp>p||aq+bq>q)return false;if(t+1<D){((t+1)%2?aq:ap)+=a.w[t];((D-1-t)%2?bq:bp)-=b.w[D-2-t];}}return true;}

struct PairIndex {
 int D,N,words;const vector<Prof>&B;
 vector<vector<uint64_t>> masks;vector<int> counts;
 PairIndex(int D,const vector<Prof>&bs):D(D),N(bs.size()),words((N+63)/64),B(bs),masks(2*D*40,vector<uint64_t>(words)),counts(2*D*40){
  for(int j=0;j<N;j++){int u=1,v=0;for(int t=0;t<D;t++){if(t)(t%2?v:u)+=B[j].w[t-1];masks[(2*t)*40+u][j/64]|=1ull<<(j%64);masks[(2*t+1)*40+v][j/64]|=1ull<<(j%64);}}
  for(int k=0;k<2*D;k++)for(int l=0;l<40;l++){auto &a=masks[40*k+l];if(l)for(int w=0;w<words;w++)a[w]|=masks[40*k+l-1][w];for(auto x:a)counts[40*k+l]+=__builtin_popcountll(x);}
 }
 int find(const Prof&a,int p,int q){int ap=1,aq=0;vector<int> ids;for(int t=0;t<D;t++){if(t)(t%2?aq:ap)+=a.w[t-1];int u=D%2?q-aq:p-ap,v=D%2?p-ap:q-aq;if(u<0||v<0)return -1;ids.push_back((2*(D-1-t))*40+u);ids.push_back((2*(D-1-t)+1)*40+v);}
  sort(ids.begin(),ids.end(),[&](int i,int j){return counts[i]<counts[j];});if(counts[ids[0]]==0)return -1;
  for(int w=0;w<words;w++){uint64_t z=masks[ids[0]][w];if(!z)continue;for(int i:ids){z&=masks[i][w];if(!z)break;}if(z){int j=w*64+__builtin_ctzll(z);assert(j<N&&compatible(a,B[j],p,q,D));return j;}}
  return -1;
 }
};
int main(int argc,char**argv){memset(memo,0xff,sizeof memo);assert(argc>=4);int n=atoi(argv[1]),p=atoi(argv[2]),D=atoi(argv[3]),q=n-p;I gap=K(n)-K(n-1);Enum A(p,q,D,gap),B(D%2?q:p,D%2?p:q,D,gap);A.run();if(D%2)B.run();auto &bs=D%2?B.res:A.res;cout<<"n="<<n<<" p="<<p<<" D="<<D<<" gap="<<gap<<" A="<<A.res.size()<<" B="<<bs.size()<<" nodes="<<A.nodes+B.nodes<<flush;bool yes=false;uint64_t tests=0;if(!A.res.empty()&&!bs.empty()){PairIndex idx(D,bs);for(size_t i=0;i<A.res.size()&&!yes;i++){tests++;int j=idx.find(A.res[i],p,q);if(j>=0){yes=true;cout<<" YES ";for(int k=0;k<D;k++)cout<<(int)A.res[i].w[k]<<',';cout<<" / ";for(int k=0;k<D;k++)cout<<(int)bs[j].w[k]<<',';cout<<" scores="<<A.res[i].score<<','<<bs[j].score;}}}if(!yes)cout<<" NO";cout<<" queries="<<tests<<endl;}
