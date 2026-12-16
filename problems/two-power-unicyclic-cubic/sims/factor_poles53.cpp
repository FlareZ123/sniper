// All connected simple cubic graphs with specified 2-factor lengths,
// up to isomorphism preserving a partially fixed 2-factor matching.
// Usage: ./factor_poles53 3 5 (a partition of an even order, each part>=3).
#include <bits/stdc++.h>
using namespace std; using U=uint64_t; using P=vector<long long>;
int n,adj[64][3],ei[64][3],mate[64],prv[64],nxt[64],start[64],sizec[64]; U av,ov,ae,oe;
bool stopFlag; unsigned long long examined,connected;
struct Sig {int internal; vector<P> p; bool operator<(Sig const &b)const {return tie(internal,p)<tie(b.internal,b.p);}};
struct Wit {int n,u,v; vector<int> order,mate,factor;};
map<Sig,Wit> sigs[2]; vector<int> factor;
bool pow2(int k){return k>=4 && (k&(k-1))==0;}
void cyc(int root,int v,U visited,U ed,int len,int first){
 if(stopFlag)return;
 for(int j=0;j<3;j++){
  int w=adj[v][j]; U e=1ULL<<ei[v][j];
  if(w==root){
   if(pow2(len)&&first<v){ov=(ov&visited)|av;av&=visited;oe=(oe&(ed|e))|ae;ae&=ed|e;if(!ov&&!oe){stopFlag=true;return;}}
   continue;
  }
  if(w<root || (visited>>w&1)||len>=(1<<(31-__builtin_clz(n))))continue;
  cyc(root,w,visited|(1ULL<<w),ed|e,len+1,len==1?w:first);
  if(stopFlag)return;
 }
}
void paths(int v,int target,int deleted,U vis,int len,P &p){
 if(v==target){p[len]++;return;}
 for(int j=0;j<3;j++){int w=adj[v][j];if(ei[v][j]==deleted||vis>>w&1)continue;paths(w,target,deleted,vis|(1ULL<<w),len+1,p);}
}
void trim(P&p){while(p.size()>1&&!p.back())p.pop_back();}
void test(){
 ++examined; int k=n;
 for(int i=0;i<n;i++){adj[i][0]=prv[i];ei[i][0]=prv[i];adj[i][1]=nxt[i];ei[i][1]=i;adj[i][2]=mate[i];if(i<mate[i])ei[i][2]=ei[mate[i]][2]=k++;}
 U seen=1, todo=1;while(todo){int v=__builtin_ctzll(todo);todo^=1ULL<<v;for(int w:adj[v])if(!(seen>>w&1)){seen|=1ULL<<w;todo|=1ULL<<w;}}if(seen!=((1ULL<<n)-1))return;++connected;
 av=ov=(1ULL<<n)-1;ae=oe=(1ULL<<k)-1;stopFlag=false;
 for(int i=0;i<n&&!stopFlag;i++)cyc(i,i,1ULL<<i,0,1,-1);
 if(stopFlag)return;
 for(int i=0;i<n;i++)for(int j=0;j<3;j++) {
  int v=adj[i][j],ed=ei[i][j];if(v<i||!(oe>>ed&1))continue;
  P p(n+1);paths(i,v,ed,1ULL<<i,1,p);trim(p);
  Sig s{(ae>>ed&1)?0:1,{p}};
  if(!sigs[0].count(s))sigs[0].emplace(s,Wit{n,i,v,{},vector<int>(mate,mate+n),factor});
 }
 for(int v=0;v<n;v++)if(ov>>v&1){
  array<pair<P,int>,3> pp;
  for(int j=0;j<3;j++){int a=adj[v][(j+1)%3],b=adj[v][(j+2)%3];P p(n+1);paths(a,b,-1,(1ULL<<v)|(1ULL<<a),1,p);trim(p);pp[j]={p,j};}
  sort(pp.begin(),pp.end());Sig s{(av>>v&1)?0:1,{pp[0].first,pp[1].first,pp[2].first}};
  if(!sigs[1].count(s))sigs[1].emplace(s,Wit{n,v,-1,{pp[0].second,pp[1].second,pp[2].second},vector<int>(mate,mate+n),factor});
 }
}
void gen(U rem){
 if(!rem){test();return;}
 int i=__builtin_ctzll(rem);rem^=1ULL<<i;
 U choices=rem&~(1ULL<<nxt[i])&~(1ULL<<prv[i]);
 // All assigned vertices and current i are fixed. Untouched factor cycles
 // can rotate or permute with equal-length untouched cycles. On a touched
 // cycle retain reflection only if it fixes every assigned vertex.
 U fixed=((1ULL<<n)-1)^rem;unsigned long long unusedSizes=0;
 while(choices){
  int j=__builtin_ctzll(choices);choices^=1ULL<<j;
  int off=start[j],m=sizec[j];U mask=((1ULL<<m)-1)<<off, f=fixed&mask;
  if(!f){if(unusedSizes>>m&1)continue;unusedSizes|=1ULL<<m;}
  else{
   int a=__builtin_ctzll(f)-off;U g=f;bool ok=true;
   while(g){int b=__builtin_ctzll(g)-off;g^=1ULL<<(off+b);if((2*a-b+m*2)%m!=b){ok=false;break;}}
   if(ok){int r=off+(2*a-(j-off)+2*m)%m;if(r<j)continue;}
  }
  mate[i]=j;mate[j]=i;gen(rem^(1ULL<<j));
 }
}
void run(){n=accumulate(factor.begin(),factor.end(),0);int off=0;for(int m:factor){for(int i=0;i<m;i++){prv[off+i]=off+(i+m-1)%m;nxt[off+i]=off+(i+1)%m;start[off+i]=off;sizec[off+i]=m;}off+=m;}
 examined=connected=0;gen((1ULL<<n)-1);int zero[2]={};for(int j=0;j<2;j++)for(auto &[s,w]:sigs[j])zero[j]+=s.internal==0;cerr<<"factor=";for(int m:factor)cerr<<m<<",";cerr<<" examined="<<examined<<" connected="<<connected<<" two="<<sigs[0].size()<<" zero2="<<zero[0]<<" three="<<sigs[1].size()<<" zero3="<<zero[1]<<"\n";
}
int main(int argc,char**argv){for(int i=1;i<argc;i++)factor.push_back(atoi(argv[i]));if(factor.empty()||*min_element(factor.begin(),factor.end())<3||accumulate(factor.begin(),factor.end(),0)>20||accumulate(factor.begin(),factor.end(),0)%2)return 2;run();for(int k=0;k<2;k++)for(auto &[s,w]:sigs[k]){cout<<k+2<<' '<<s.internal<<' '<<w.n<<' '<<w.u<<' '<<w.v<<' ';for(auto x:w.factor)cout<<x<<',';cout<<' ';for(auto x:w.order)cout<<x<<',';cout<<' ';for(auto x:w.mate)cout<<x<<',';for(auto &p:s.p){cout<<' ';for(auto x:p)cout<<x<<',';}cout<<'\n';}}
