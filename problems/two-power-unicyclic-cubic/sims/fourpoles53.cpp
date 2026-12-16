// Adjacent-vertex deletion four-poles, retaining all four boundary stubs
// even when two stubs meet the same remaining vertex. Capped counts 0,1,2+.
#include <bits/stdc++.h>
using namespace std;using U=uint32_t;using P=vector<int>;using Sig=vector<P>;
int n,adj[32][3],ei[32][3],mate[32],prv[32],nxt[32],start[32],sizec[32];U ae,oe;bool stopFlag;unsigned long long examined,connected;vector<int> factor;
struct Wit{int n,u,v;vector<int> factor,mate,ports;};
map<pair<int,Sig>,Wit> sigs;
bool pow2(int k){return k>=4&&(k&(k-1))==0;}
void cyc(int root,int v,U visited,int len,int first){
 if(stopFlag)return;
 for(int j=0;j<3;j++){
  int w=adj[v][j];
  if(w==root){if(pow2(len)&&first<v){U inc=0,vs=visited;while(vs){int x=__builtin_ctz(vs);vs^=1u<<x;for(int e:ei[x])inc|=1u<<e;}oe=(oe&inc)|ae;ae&=inc;if(!oe){stopFlag=true;return;}}continue;}
  if(w<root||visited>>w&1||len>=(1<<(31-__builtin_clz(n))))continue;
  cyc(root,w,visited|1u<<w,len+1,len==1?w:first);if(stopFlag)return;
 }
}
void paths(int v,int target,U seen,U gone,map<U,int>& p){
 if(v==target){U m=seen&~gone;p[m]=min(2,p[m]+1);return;}
 for(int w:adj[v])if(!(seen>>w&1))paths(w,target,seen|1u<<w,gone,p);
}
void trim(P&p){while(p.size()>1&&p.back()==0)p.pop_back();}
P countp(const map<U,int>&m){P p(n+1);for(auto [k,v]:m){int t=__builtin_popcount(k);p[t]=min(2,p[t]+v);}trim(p);return p;}
P countpair(const map<U,int>&a,const map<U,int>&b){P p(n+1);for(auto [u,x]:a)for(auto [v,y]:b)if(!(u&v)){int t=__builtin_popcount(u|v);p[t]=min(2,p[t]+x*y);}trim(p);return p;}
const int PAIRS[6][2]={{0,1},{0,2},{0,3},{1,2},{1,3},{2,3}};
int pid[4][4];
int did[4][4];
void record(int u,int v,int e){
 vector<int> p;for(int x:adj[u])if(x!=v)p.push_back(x);for(int x:adj[v])if(x!=u)p.push_back(x);
 int q=(ae>>e&1)?0:1;U gone=(1u<<u)|(1u<<v);
 map<U,int> ps[6];Sig s(9);
 for(int i=0;i<6;i++){int a=p[PAIRS[i][0]],b=p[PAIRS[i][1]];paths(a,b,gone|1u<<a,gone,ps[i]);s[i]=countp(ps[i]);}
 s[6]=countpair(ps[0],ps[5]);s[7]=countpair(ps[1],ps[4]);s[8]=countpair(ps[2],ps[3]);
 vector<int> perm={0,1,2,3},bestperm=perm;Sig best=s;
 do{Sig t(9);for(int i=0;i<6;i++)t[i]=s[pid[perm[PAIRS[i][0]]][perm[PAIRS[i][1]]]];for(int i=0;i<3;i++)t[i+6]=s[6+did[perm[0]][perm[i+1]]];if(t<best){best=t;bestperm=perm;}}while(next_permutation(perm.begin(),perm.end()));
 vector<int> pp;for(int i:bestperm)pp.push_back(p[i]);if(!sigs.count({q,best}))sigs.emplace(make_pair(q,best),Wit{n,u,v,factor,vector<int>(mate,mate+n),pp});
}
void test(){++examined;int k=n;for(int i=0;i<n;i++){adj[i][0]=prv[i];ei[i][0]=prv[i];adj[i][1]=nxt[i];ei[i][1]=i;adj[i][2]=mate[i];if(i<mate[i])ei[i][2]=ei[mate[i]][2]=k++;}
 U seen=1,todo=1;while(todo){int v=__builtin_ctz(todo);todo^=1u<<v;for(int w:adj[v])if(!(seen>>w&1)){seen|=1u<<w;todo|=1u<<w;}}if(seen!=((1u<<n)-1))return;++connected;
 ae=oe=(1u<<k)-1;stopFlag=false;for(int i=0;i<n&&!stopFlag;i++)cyc(i,i,1u<<i,1,-1);if(stopFlag)return;
 for(int i=0;i<n;i++)for(int j=0;j<3;j++){int w=adj[i][j],e=ei[i][j];if(w>i&&(oe>>e&1))record(i,w,e);}
}
void gen(U rem){
 if(!rem){test();return;}
 int i=__builtin_ctz(rem);rem^=1u<<i;U choices=rem&~(1u<<nxt[i])&~(1u<<prv[i]);U fixed=((1u<<n)-1)^rem,unusedSizes=0;
 while(choices){int j=__builtin_ctz(choices);choices^=1u<<j;int off=start[j],m=sizec[j];U mask=((1u<<m)-1)<<off,f=fixed&mask;
  if(!f){if(unusedSizes>>m&1)continue;unusedSizes|=1u<<m;}
  else{int a=__builtin_ctz(f)-off;U g=f;bool ok=true;while(g){int b=__builtin_ctz(g)-off;g^=1u<<(off+b);if((2*a-b+2*m)%m!=b){ok=false;break;}}if(ok){int r=off+(2*a-(j-off)+2*m)%m;if(r<j)continue;}}
  mate[i]=j;mate[j]=i;gen(rem^(1u<<j));
 }
}
int main(int argc,char**argv){for(int i=0;i<6;i++)pid[PAIRS[i][0]][PAIRS[i][1]]=pid[PAIRS[i][1]][PAIRS[i][0]]=i;for(int a=0;a<4;a++)for(int b=a+1;b<4;b++)did[a][b]=did[b][a]=(a^b)-1;
 for(int i=1;i<argc;i++)factor.push_back(atoi(argv[i]));if(factor.empty()||*min_element(factor.begin(),factor.end())<3)return 2;n=accumulate(factor.begin(),factor.end(),0);if(n>18||n%2)return 2;int off=0;for(int m:factor){for(int i=0;i<m;i++){prv[off+i]=off+(i+m-1)%m;nxt[off+i]=off+(i+1)%m;start[off+i]=off;sizec[off+i]=m;}off+=m;}
 gen((1u<<n)-1);int z=0;for(auto &[s,w]:sigs)z+=s.first==0;cerr<<"factor=";for(int m:factor)cerr<<m<<",";cerr<<" examined="<<examined<<" connected="<<connected<<" signatures="<<sigs.size()<<" zero="<<z<<"\n";
 for(auto &[s,w]:sigs){cout<<s.first<<' '<<w.n<<' '<<w.u<<' '<<w.v<<' ';for(auto x:w.factor)cout<<x<<',';cout<<' ';for(auto x:w.ports)cout<<x<<',';cout<<' ';for(auto x:w.mate)cout<<x<<',';for(auto &p:s.second){cout<<' ';for(auto x:p)cout<<x<<',';}cout<<'\n';}
}
