#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstring>
#include <functional>
#include <iostream>
#include <map>
#include <set>
#include <tuple>
#include <vector>
using namespace std; using I=int64_t;
I K(int n){I z[]={0,1,3,6,12,20,33,49,74,105,151,209,303,421,605};if(n<=14)return z[n];auto pow3=[](int k){I r=1;while(k--)r*=3;return r;};int k;if(n%3==0){k=(n-6)/3;return (121*pow3(k)+66*k-9)/4;}if(n%3==1){k=(n-10)/3;return (529*pow3(k)+66*k+31)/4;}k=(n-8)/3;return (253*pow3(k)+66*k+11)/4;}
I c2(int w){return I(w)*(w-1)/2;} I B(int w){return I(w)*w/4;}
I memo[40][21][21][21];
I prod(int m,int d,int s,int u){if(m<d+s+u||m<0)return 0;if(d+s+u==0)return m==0?1:0;I &r=memo[m][d][s][u];if(r>=0)return r;r=0;if(d)for(int a=2;a<=m-(d+s+u-1);a++)r=max(r,B(a)*prod(m-a,d-1,s,u));else if(s)for(int a=1;a<=m-(s+u-1);a++)r=max(r,I(a)*prod(m-a,0,s-1,u));else r=1;return r;}
struct Trade {int e,x,m;}; map<pair<int,int>,vector<Trade>> trcache;
I binomcap(int n,int k,I lim){if(k>n)return 0;k=min(k,n-k);I r=1;for(int j=1;j<=k;j++){r=r*(n-j+1)/j;if(r>lim)return lim+1;}return r;}
const vector<Trade>& trade(int a,int b){auto key=make_pair(a,b);auto it=trcache.find(key);if(it!=trcache.end())return it->second;vector<Trade> vals;
 if(a==1)vals.push_back({b,0,0});else if(b==1)for(int e=1;e<=a;e++)vals.push_back({e,e*(a-e),0});
 else if(a<=9&&binomcap((1<<a)+b-2,b,200000)<=200000){set<tuple<int,int,int>> out;vector<int> masks;function<void(int,int)> rec=[&](int left,int lo){if(!left){int E=0,X=0,M=0;for(int z:masks){int d=__builtin_popcount((unsigned)z);E+=d;X+=d*(a-d);}for(int i=0;i<a;i++)for(int j=i+1;j<a;j++){int u=0,v=0;for(int z:masks){u+=((z>>i&1)&&!(z>>j&1));v+=((z>>j&1)&&!(z>>i&1));}M+=u*v;}out.emplace(E,X,M);return;}for(int z=lo;z<(1<<a);z++){masks.push_back(z);rec(left-1,z);masks.pop_back();}};rec(b,1);for(auto [e,x,m]:out)vals.push_back({e,x,m});}
 else {for(int e=b;e<=a*b;e++){int q=e/b,r=e%b;int X=(b-r)*q*(a-q)+r*(q+1)*(a-q-1);int M=min<I>(c2(a)*(b*b/4),c2(b)*(a*a/4));vals.push_back({e,X,M});}}
 sort(vals.begin(),vals.end(),[](auto u,auto v){return tie(u.e,u.x,u.m)>tie(v.e,v.x,v.m);});vector<Trade> ans;for(auto u:vals){bool dom=false;for(auto v:ans)if(u.e==v.e&&u.x<=v.x&&u.m<=v.m){dom=true;break;}if(!dom)ans.push_back(u);}return trcache.emplace(key,move(ans)).first->second;
}
Trade maxi[40][40];bool computed[40][40];
Trade maximum(int a,int b){if(!computed[a][b]){Trade z{0,0,0};for(auto t:trade(a,b)){z.e=max(z.e,t.e);z.x=max(z.x,t.x);z.m=max(z.m,t.m);}maxi[a][b]=z;computed[a][b]=1;}return maxi[a][b];}
// Literal prefix enumeration: count shortest paths through root by endpoint depths.
// Column multisets exhaust all matrices up to relabeling of each new layer.
using Count=vector<I>;
struct Prefix {int L;vector<Count> frontier;};
map<vector<int>,Prefix> pcache;
I config_count(const vector<int>&w,I limit){I count=1;for(int t=1;t<(int)w.size();t++){if(w[t-1]>16)return limit+1;I z=binomcap((1<<w[t-1])+w[t]-2,w[t],limit/count);if(z>limit/count)return limit+1;count*=z;}return count;}
int ix(int i,int j){return j*(j+1)/2+i;}
const Prefix& prefix(const vector<int>&w){auto it=pcache.find(w);if(it!=pcache.end())return it->second;int L=w.size();vector<int> off(L+1),depth{0};off[0]=0;int n=1;for(int t=1;t<=L;t++){off[t]=n;n+=w[t-1];for(int k=0;k<w[t-1];k++)depth.push_back(t);}assert(n<40);vector<uint64_t> adj(n);vector<I> ways(n);ways[0]=1;for(int v=1;v<off[1]+w[0];v++){adj[0]|=1ull<<v;adj[v]=1;ways[v]=1;}
 set<Count> raw;
 auto finish=[&](){Count c((L+1)*(L+2)/2,0);c[0]=1;for(int u=1;u<n;u++)c[ix(0,depth[u])]+=ways[u];for(int u=1;u<n;u++){uint64_t vis=1ull<<u,fr=vis;int d=0;while(fr&&d<2*L){uint64_t nxt=0;while(fr){int v=__builtin_ctzll(fr);fr&=fr-1;nxt|=adj[v];}nxt&=~vis;vis|=nxt;fr=nxt;d++;while(nxt){int v=__builtin_ctzll(nxt);nxt&=nxt-1;if(v>u&&d==depth[u]+depth[v])c[ix(depth[u],depth[v])]+=ways[u]*ways[v];}}}raw.insert(move(c));};
 function<void(int)> layer=[&](int t){if(t>L){finish();return;}int a=w[t-2],b=w[t-1],prev=off[t-1],cur=off[t];function<void(int,int)> cols=[&](int k,int lo){if(k==b){layer(t+1);return;}int v=cur+k;for(int m=lo;m<(1<<a);m++){I sum=0;adj[v]=0;for(int r=0;r<a;r++)if(m>>r&1){adj[v]|=1ull<<(prev+r);adj[prev+r]|=1ull<<v;sum+=ways[prev+r];}ways[v]=sum;cols(k+1,m);for(int r=0;r<a;r++)adj[prev+r]&=~(1ull<<v);adj[v]=0;}};cols(0,1);};
 layer(2);vector<Count> front; // Sort by decreasing lexicographic vector, then remove dominated.
 for(auto it=raw.rbegin();it!=raw.rend();it++){bool dominated=false;for(auto&f:front){bool ok=true;for(size_t k=0;k<f.size();k++)if(f[k]<(*it)[k]){ok=false;break;}if(ok){dominated=true;break;}}if(!dominated)front.push_back(*it);}return pcache.emplace(w,Prefix{L,move(front)}).first->second;
}

struct Term{int i,j;};struct Prof{array<uint8_t,40> w{},low{};array<int,40> miss{};I score=0;};

I totalcap(const Prof& f,int D,int n){
 int w[40]{1};for(int i=1;i<=D;i++)w[i]=f.w[i-1];bool all=true;int block[40]{},nb=0;vector<pair<int,int>> blocks;int l=0;
 for(int t=0;t<D;t++){all=all&&(f.low[t]==w[t]);block[t]=nb;if(all&&f.miss[t]==0){blocks.emplace_back(l,t);l=t+1;nb++;}}block[D]=nb;blocks.emplace_back(l,D);
 I ans=0;for(int a=0;a<=D;a++){I z=w[a];for(int b=a+1;b<=D;b++){z*=w[b];if(block[a]!=block[b])ans+=z;}}
 for(auto [a,b]:blocks){if(a==b){ans+=w[a]+c2(w[a])*((a?w[a-1]:0)+(a<D?w[a+1]:0));continue;}int inner=0;for(int i=a;i<=b;i++)inner+=w[i];int outer=(a?w[a-1]:0)+(b<D?w[b+1]:0);int sz=inner+outer;if(sz>=n)return INT64_MAX/4;ans+=K(sz)-I(inner)*outer-c2(outer)-outer;}
 return ans;
}
struct Enum{
 int p,q,D;I gap;vector<Term> terms; vector<Prof> res; uint64_t nodes=0;array<uint8_t,40>w{};array<int,40> miss{};
 struct Counts{int a[2][3]{};};vector<vector<Counts>> cs;
 Enum(int p,int q,int D,I gap):p(p),q(q),D(D),gap(gap){for(int j=1;j<=D;j++)for(int i=0;i<=min(j,D-j);i++)terms.push_back({i,j});cs.resize(D+1,vector<Counts>(terms.size()));for(int l=0;l<=D;l++)for(size_t t=0;t<terms.size();t++)for(int k=l+1;k<=D;k++)cs[l][t].a[k%2][k<=terms[t].i?0:k<=terms[t].j?1:2]++;}
 // Backward pairing: unequal arm doubles have B(w) choices; equal arms anchor a pair.
 I remprod(int m,int d,int s,int u,bool anchor){if(!anchor)return prod(m,d,s,u);if(!d)return 0;I z=0;for(int a=2;a<=m-(d+s+u-1);a++)z=max(z,c2(a)*prod(m-a,d-1,s,u));return z;}
 I cap(int l,int x,int y){I z=1;I vals[500];I bs[41]{1},ss[41]{1};for(int t=1;t<=l;t++){bs[t]=bs[t-1]*B(w[t-1]);ss[t]=ss[t-1]*w[t-1];}
  for(size_t t=0;t<terms.size();t++){auto [i,j]=terms[t];int a=min(i,l),b=min(j,l);I h=bs[a]*(ss[b]/ss[a]);if(i==j&&l&&h){I best=h/B(w[0])*c2(w[0]);for(int k=1;k<a;k++)best=min(best,h/B(w[k])*c2(w[k]));h=best;}if(h){auto &c=cs[l][t];h*=prod(x,c.a[0][0],c.a[0][1],c.a[0][2]);h*=remprod(y,c.a[1][0],c.a[1][1],c.a[1][2],i==j&&l==0);}vals[t]=h;z+=h;}if(z<gap)return z;
  int end=l==D?l-1:min(l-1,2);I ub=z;for(int t=1;t<=end;t++){
   int a=w[t-1],b=w[t];if(a==1){if(l==D)miss[t]=0;continue;}I c0=1,E=0,X=0,M=0,ME=0,eq[500],eqden[500];int ne=0;
   // Each chosen adjacent pair is an anchor; other doubles are extended forwards/backwards.
   for(size_t k=0;k<terms.size();k++){auto [i,j]=terms[k];if(!vals[k])continue;if(j<=t){c0+=vals[k];continue;}
    I v=1;for(int s=1;s<=min(j,l);s++)if(s!=t&&s!=t+1)v*=s<=i?B(w[s-1]):w[s-1];auto &c=cs[l][k];v*=prod(x,c.a[0][0],c.a[0][1],c.a[0][2]);v*=prod(y,c.a[1][0],c.a[1][1],c.a[1][2]);
    if(i>=t+1){if(i==j){eq[ne]=v;eqden[ne++]=vals[k];}else M+=v;}else if(i==t)X+=v;else E+=v;
   }
   I best=0;int mine=a*b+1;for(auto h:trade(a,b)){I cur=E*h.e+X*h.x+M*min<I>(h.m,B(a)*B(b));for(int k=0;k<ne;k++)cur+=min(eq[k]*h.m,eqden[k]);best=max(best,cur);if(c0+cur>=gap)mine=min(mine,h.e);}ub=min(ub,c0+best);if(ub<gap)return ub;if(l==D){assert(mine<=a*b);miss[t]=a*b-mine;}
  }
  // Joint exact prefix optimization, weighted by all remaining arm-length terms.
  if(l>=3){int L=min(l,5);vector<int> pw;while(L>=3){pw.assign(w.begin(),w.begin()+L);if(config_count(pw,100000)<=100000)break;L--;}
   if(L>=3){const auto& pr=prefix(pw);Count coeff((L+1)*(L+2)/2,0);coeff[0]=1;
    for(size_t k=0;k<terms.size();k++){auto [i,j]=terms[k];if(!vals[k])continue;I v=1;for(int s=L+1;s<=min(j,l);s++)v*=s<=i?B(w[s-1]):w[s-1];auto &c=cs[l][k];v*=prod(x,c.a[0][0],c.a[0][1],c.a[0][2]);v*=prod(y,c.a[1][0],c.a[1][1],c.a[1][2]);coeff[ix(min(i,L),min(j,L))]+=v;}
    I best=0;for(auto&f:pr.frontier){I v=0;for(size_t k=0;k<f.size();k++)v+=f[k]*coeff[k];best=max(best,v);}ub=min(ub,best);
   }
  }
  return ub;
 }
 void rec(int l,int x,int y){nodes++;I ub=cap(l,x,y);if(ub<gap)return;if(l==D){assert(x==0&&y==0);// Coupled literal prefix bound, with a forced missing-edge count at a later transition.
  for(int L=2;L<=min(5,D-2);L++){
   vector<int> pw(w.begin(),w.begin()+L);if(config_count(pw,100000)>100000)break;
   const auto& pr=prefix(pw);int z=(L+1)*(L+2)/2;Count coeff(z,0);coeff[0]=1;vector<Count> slope(D,Count(z,0));
   for(auto [i,j]:terms){I v=1;for(int s=L+1;s<=j;s++)v*=s<=i?B(w[s-1]):w[s-1];int k=ix(min(i,L),min(j,L));coeff[k]+=v;
    for(int t=max(L+1,i+1);t<j;t++){I den=I(w[t-1])*w[t];assert(v%den==0);slope[t][k]+=v/den;}}
   vector<I> totals;for(auto&f:pr.frontier){I v=0;for(int k=0;k<z;k++)v+=f[k]*coeff[k];totals.push_back(v);}
   for(int t=L+1;t<D;t++)if(miss[t]){int allowed=-1;for(size_t m=0;m<pr.frontier.size();m++){I v=totals[m];if(v<gap)continue;I b=0;for(int k=0;k<z;k++)b+=pr.frontier[m][k]*slope[t][k];if(b==0){allowed=miss[t];break;}allowed=max<I>(allowed,min<I>(miss[t],(v-gap)/b));}if(allowed<0)return;miss[t]=allowed;}
  }
  Prof f;f.w=w;f.score=ub;f.low[0]=f.low[D]=1;for(int t=D-1;t>=1;t--)f.low[t]=max(1,int(w[t-1])-miss[t]/f.low[t+1]);f.miss=miss;if(totalcap(f,D,p+q)<K(p+q))return;res.push_back(f);return;}int parity=(l+1)%2, rem=parity?y:x,slots=cs[l][0].a[parity][0]+cs[l][0].a[parity][1]+cs[l][0].a[parity][2];for(int a=1;a<=rem-slots+1;a++){if(slots==1&&a!=rem)continue;w[l]=a;rec(l+1,x-(parity?0:a),y-(parity?a:0));}}
 void run(){if(p-1<D/2||q<(D+1)/2)return;rec(0,p-1,q);}
};
bool compatible(const Prof& a,const Prof&b,int p,int q,int D){
 for(int i=1;i<D;i++)if(a.low[i]>b.w[D-i-1]||b.low[D-i]>a.w[i-1])return false;
 int ap=1,aq=0,bp=1,bq=0;for(int l=1;l<D;l++)(l%2?bq:bp)+=b.w[l-1];for(int t=0;t<D;t++){if(D%2?ap+bq>p||aq+bp>q:ap+bp>p||aq+bq>q)return false;if(t+1<D){((t+1)%2?aq:ap)+=a.w[t];((D-1-t)%2?bq:bp)-=b.w[D-2-t];}}
 int wa[40]{1},wb[40]{1},c[40];for(int i=1;i<=D;i++){wa[i]=a.w[i-1];wb[i]=b.w[i-1];}int pa[40][2]{},pb[40][2]{};for(int i=0;i<=D;i++){if(i){for(int k=0;k<2;k++){pa[i][k]=pa[i-1][k];pb[i][k]=pb[i-1][k];}}pa[i][i%2]+=wa[i];pb[i][i%2]+=wb[i];}
 for(int i=0;i<=D;i++){int k=i%2;int bound=pa[i][k]+pb[D-i][k^(D%2)]-(k?q:p);c[i]=max({int(a.low[i]),int(b.low[D-i]),bound});if(c[i]>min(wa[i],wb[D-i]))return false;}
 bool changed=true;while(changed){changed=false;for(int i=1;i<D;i++){int v=max({c[i],wa[i]-a.miss[i]/c[i+1],wb[D-i]-b.miss[D-i]/c[i-1]});if(v>min(wa[i],wb[D-i]))return false;if(v>c[i]){c[i]=v;changed=true;}}}
 Prof A=a,B=b;for(int i=0;i<=D;i++){A.low[i]=B.low[D-i]=c[i];}for(int t=0;t<D;t++)if(c[t]==wa[t]&&c[t]==wb[D-t]&&c[t+1]==wa[t+1]&&c[t+1]==wb[D-t-1])A.miss[t]=B.miss[D-t-1]=min(a.miss[t],b.miss[D-t-1]);
 return totalcap(A,D,p+q)>=K(p+q)&&totalcap(B,D,p+q)>=K(p+q);
}
struct PairIndex {int D,N,words;const vector<Prof>&B;vector<vector<uint64_t>> masks;vector<int> counts;
 PairIndex(int D,const vector<Prof>&bs):D(D),N(bs.size()),words((N+63)/64),B(bs),masks(4*D*40,vector<uint64_t>(words)),counts(4*D*40){
  for(int j=0;j<N;j++){int u=1,v=0;for(int t=0;t<D;t++){if(t)(t%2?v:u)+=B[j].w[t-1];masks[(4*t)*40+u][j/64]|=1ull<<(j%64);masks[(4*t+1)*40+v][j/64]|=1ull<<(j%64);if(t){masks[(4*t+2)*40+B[j].w[t-1]][j/64]|=1ull<<(j%64);masks[(4*t+3)*40+B[j].low[t]][j/64]|=1ull<<(j%64);}}}
  for(int k=0;k<4*D;k++)for(int l=0;l<40;l++){int v=k%4==2?39-l:l;auto &a=masks[40*k+v];if(l)for(int w=0;w<words;w++)a[w]|=masks[40*k+(k%4==2?v+1:v-1)][w];for(auto x:a)counts[40*k+v]+=__builtin_popcountll(x);}
 }
 int find(const Prof&a,int p,int q){int ap=1,aq=0;vector<int> ids;for(int t=0;t<D;t++){if(t)(t%2?aq:ap)+=a.w[t-1];int u=D%2?q-aq:p-ap,v=D%2?p-ap:q-aq;if(u<0||v<0)return -1;ids.push_back((4*(D-1-t))*40+u);ids.push_back((4*(D-1-t)+1)*40+v);if(t){ids.push_back((4*(D-t)+2)*40+a.low[t]);ids.push_back((4*(D-t)+3)*40+a.w[t-1]);}}
  sort(ids.begin(),ids.end(),[&](int i,int j){return counts[i]<counts[j];});if(counts[ids[0]]==0)return -1;for(int w=0;w<words;w++){uint64_t z=masks[ids[0]][w];if(!z)continue;for(int i:ids){z&=masks[i][w];if(!z)break;}while(z){int j=w*64+__builtin_ctzll(z);z&=z-1;assert(j<N);if(compatible(a,B[j],p,q,D))return j;}}return -1;}
};
int main(int argc,char**argv){memset(memo,0xff,sizeof memo);assert(argc>=4);int n=atoi(argv[1]),p=atoi(argv[2]),D=atoi(argv[3]),q=n-p;I gap=K(n)-K(n-1);Enum A(p,q,D,gap),B(D%2?q:p,D%2?p:q,D,gap);A.run();if(D%2)B.run();auto &bs=D%2?B.res:A.res;cout<<"n="<<n<<" p="<<p<<" D="<<D<<" gap="<<gap<<" A="<<A.res.size()<<" B="<<bs.size()<<" nodes="<<A.nodes+B.nodes<<flush;bool yes=false;uint64_t tests=0;if(!A.res.empty()&&!bs.empty()){PairIndex idx(D,bs);for(size_t i=0;i<A.res.size()&&!yes;i++){tests++;int j=idx.find(A.res[i],p,q);if(j>=0){yes=true;cout<<" YES ";for(int k=0;k<D;k++)cout<<(int)A.res[i].w[k]<<',';cout<<" / ";for(int k=0;k<D;k++)cout<<(int)bs[j].w[k]<<',';cout<<" scores="<<A.res[i].score<<','<<bs[j].score;cout<<" low=";for(int k=0;k<=D;k++)cout<<(int)A.res[i].low[k]<<',';cout<<" / ";for(int k=0;k<=D;k++)cout<<(int)bs[j].low[k]<<',';}}}if(!yes)cout<<" NO";cout<<" queries="<<tests<<endl;}
