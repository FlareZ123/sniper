#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <numeric>
#include <vector>
using namespace std;
using I=int64_t; using V=array<I,4>;
const I INF=(I)4e18;
V add(V a,const V& b){for(int i=0;i<4;i++)a[i]+=b[i];return a;}
V scale(V a,int m){for(auto &x:a)x*=m;return a;}
V timesx(V a){return {-a[3],a[0],a[1]-3*a[3],a[2]};}
I dot(V a,V b){__int128 s=0;for(int i=0;i<4;i++)s+=(__int128)a[i]*b[i];assert(-INF<s&&s<INF);return (I)s;}
int pc(int x){return __builtin_popcount((unsigned)x);}
V B[8][32];
void init(){B[0][0]={1,0,0,0};for(int d=1;d<32;d++)B[0][d]=add(B[0][d-1],timesx(B[0][d-1]));for(int j=1;j<8;j++)for(int d=0;d<32;d++)B[j][d]=timesx(B[j-1][d]);}
vector<vector<int>> shapes[5];
void shapes_init(){for(int k=0;k<=4;k++){int ix[4][4]={};int l=0;for(int i=0;i<k;i++)for(int j=i+1;j<k;j++)ix[i][j]=ix[j][i]=l++;for(int code=0;code<(1<<l);code++){vector<int> p(k);iota(p.begin(),p.end(),0);bool canonical=true;do{int c=0;for(int i=0;i<k;i++)for(int j=i+1;j<k;j++)if(code>>ix[p[i]][p[j]]&1)c|=1<<ix[i][j];if(c<code){canonical=false;break;}}while(next_permutation(p.begin(),p.end()));if(!canonical)continue;vector<int> C;for(int S=1;S<(1<<k);S++){bool ok=true;for(int i=0;i<k;i++)if(S>>i&1)for(int j=i+1;j<k;j++)if((S>>j&1)&&!(code>>ix[i][j]&1))ok=false;if(ok)C.push_back(S);}shapes[k].push_back(C);}}}
struct Result{I s=INF;V v={};uint64_t nodes=0;};
struct Oracle {
 int r; V w; I mn[8][32][32]; int arg[8][32][32];
 Oracle(int R,V W):r(R),w(W){for(int j=0;j<8;j++)for(int l=0;l<=r;l++){I b=INF;int a=-1;for(int h=l;h<=r;h++){I s=dot(w,B[j][h]);if(s<b)b=s,a=h;mn[j][l][h]=b;arg[j][l][h]=a;}}}
 Result shape(const vector<int>& cl,int k,bool local,I initial=INF){
  Result out;out.s=initial; int total=r-(local?1:0),t=cl.size();
  for(int S:cl)if(pc(S)+(local?1:0)>r)return out;
  vector<int> atom;for(int a=1;a<(1<<k);a++)atom.push_back(a);sort(atom.begin(),atom.end(),[](int a,int b){return pc(a)!=pc(b)?pc(a)>pc(b):a<b;});
  int na=atom.size(); int last[16]={},p[16]={},rank[16]={},cap[16]={};vector<int> contains[16];
  for(int i=0;i<t;i++){rank[i]=pc(cl[i])+(local?1:0);cap[i]=r-rank[i];last[i]=-1;for(int h=0;h<na;h++)if((atom[h]&cl[i])==cl[i]){last[i]=h;contains[h].push_back(i);}}
  auto go=[&](auto&&self,int at,int mass)->void{
    out.nodes++;
    int rem=total-mass;
    I bound=local?mn[1][mass][total]:0;
    for(int i=0;i<t;i++){
      int lo=p[i],hi=min(cap[i],lo+(last[i]>=at?rem:0)); if(lo>hi)return;
      bound+=mn[rank[i]][lo][hi];
    }
    if(bound>=out.s)return;
    if(at==na||rem==0){V v={};if(local)v=B[1][arg[1][mass][total]];for(int i=0;i<t;i++)v=add(v,B[rank[i]][p[i]]);assert(dot(w,v)==bound);out.s=bound;out.v=v;return;}
    int mx=rem;for(int i:contains[at])mx=min(mx,cap[i]-p[i]);
    vector<pair<I,int>> choices;choices.reserve(mx+1);
    for(int c=0;c<=mx;c++){I lo=local?mn[1][mass+c][total]:0;for(int i=0;i<t;i++){int a=p[i],b=min(cap[i],a+(last[i]>at?rem-c:0));lo+=mn[rank[i]][a][b];}
      for(int i:contains[at]){int a=p[i],b=min(cap[i],a+(last[i]>at?rem-c:0));lo-=mn[rank[i]][a][b];a+=c;b=min(cap[i],a+(last[i]>at?rem-c:0));lo+=mn[rank[i]][a][b];}
      if(lo<out.s)choices.emplace_back(lo,c);
    }
    sort(choices.begin(),choices.end());
    for(auto [b,c]:choices){if(b>=out.s)break;for(int i:contains[at])p[i]+=c;self(self,at+1,mass+c);for(int i:contains[at])p[i]-=c;}
  };
  go(go,0,0);return out;
 }
 Result support(int k,bool local){Result out;for(auto&c:shapes[k]){auto z=shape(c,k,local,out.s);out.nodes+=z.nodes;if(z.s<out.s){out.s=z.s;out.v=z.v;}}return out;}
};
int main(){ios::sync_with_stdio(false);cin.tie(nullptr);init();shapes_init();int n,r,q,limit,kfive,tail;V w; I expected;
 while(cin>>n>>r>>q>>limit>>kfive>>tail>>w[0]>>w[1]>>w[2]>>w[3]>>expected){
  assert(4<=r&&r<n&&n<=26&&4<=q&&q<=5&&limit>=0&&limit<=max(0,n-r-4)&&kfive>=-1&&kfive<=limit&&tail>=0&&tail<=4&&tail<=n-r);
  int m=n-r;Oracle o(r,w);Result M[5],N4,K4;uint64_t nodes=0;
  for(int k=0;k<=min(4,m-1);k++){
   Result z;
   for(auto &c:shapes[k]){bool comp=(k==4&&c.size()==15);if(comp&&q==4)continue;auto a=o.shape(c,k,true,comp?K4.s:z.s);nodes+=a.nodes;if(comp){if(a.s<K4.s)K4=a;}else if(a.s<z.s)z=a;}
   if(k==4){N4=z;if(M[3].s<N4.s)N4=M[3];if(K4.s<z.s)z=K4;}
   if(k&&M[k-1].s<=z.s)M[k]=M[k-1];else M[k]=z;
  }
  V v=B[0][r];
  if(tail){auto z=o.support(tail,false);nodes+=z.nodes;v=add(v,z.v);}
  for(int h=tail;h<min(m,4);h++)v=add(v,M[h].v);
  if(m>4){int h=m-4;
   if(kfive<0){v=add(v,scale(M[3].v,h-limit));v=add(v,scale(M[4].v,limit));}
   else{assert(q==5||kfive==0);if(kfive)v=add(v,scale(K4.v,kfive));v=add(v,scale(M[3].v,h-limit));if(limit>kfive)v=add(v,scale(N4.v,limit-kfive));}
  }
  I score=dot(w,v);assert(score==expected&&score>0);
  cout<<n<<" "<<r<<" q="<<q<<" limit="<<limit<<" score="<<score<<" nodes="<<nodes<<" PASS"<<endl;
 }
}
