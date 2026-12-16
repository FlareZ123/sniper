#include <bits/stdc++.h>
using namespace std;
// Exact left-to-right transfer over boundary event sequences.
// Explicit caps make a negative result incomplete, never a false UNSAT.
constexpr int MAXN=120;
int N,n,M,S;vector<int>P,K,lo,hi,pos;vector<vector<int>> leftCand;vector<vector<uint8_t>> rightOK;
struct State{string L,R,order;int used,parent;};
vector<vector<State>> levels;unordered_map<string,int>seen;long long calls=0,maxcalls;size_t cap;bool truncated=false;int pile,mp,m,ex,par,used;const State*previous;
int8_t need[MAXN];int positive;string L,R,ord;vector<State>*dest;
int8_t baseNeed[MAXN];
int upd(int q,int d){int old=need[q],nw=old+d;need[q]=nw;int change=max(0,nw)-max(0,old);positive+=change;return change;}
void emit(){string key;key.reserve(2*m+2);key.append(reinterpret_cast<const char*>(&used),sizeof used);key.append(reinterpret_cast<const char*>(&m),sizeof m);key+=L;key+=R;if(seen.count(key))return;if(dest->size()>=cap){truncated=true;return;}seen.emplace(move(key),dest->size());dest->push_back({L,R,ord,used,par});}
bool pairgood(int a,int b,int x,int y){if(a<b&&(a+1)/2==(b+1)/2){if(a!=2*pile-1||b!=2*pile)return false;if(x<mp||y<m)return false;}return true;}
void dfs(int a,int b,int x,int y){if(++calls>maxcalls){truncated=true;return;}if(!pairgood(x,y,a,b))return;
 if(a==mp&&b==m){if(x==2*pile-1&&y==2*pile&&positive==0)emit();return;}
 if(a<mp){int l=(uint8_t)previous->L[a],r=(uint8_t)previous->R[a];if(x==l&&r>x&&r>y){ord.push_back('L');dfs(a+1,b,y,r);ord.pop_back();}}
 if(b<m&&rightOK[pile][y]){int rem=m-b-1;upd(y,-1);if(positive<=rem+1){R.push_back(char(y));ord.push_back('R');int mx=min(x,y);for(int c:leftCand[pile]){if(c>=mx)break;upd(c,1);if(positive<=rem){L.push_back(char(c));dfs(a,b+1,c,x);L.pop_back();}upd(c,-1);if(calls>maxcalls)break;}ord.pop_back();R.pop_back();}upd(y,1);}
}
int main(int argc,char**argv){assert(argc==4);ifstream in(argv[1]);int q;while(in>>q)P.push_back(q);N=P.size();n=N/2;assert(N>0&&N%2==0&&N<MAXN);auto sorted=P;sort(sorted.begin(),sorted.end());for(int i=0;i<N;i++)assert(sorted[i]==i+1);cap=stoull(argv[2]);maxcalls=stoll(argv[3]);M=0;K.assign(n+1,0);pos.assign(N+1,0);lo.assign(N+1,0);hi.assign(N+1,0);for(int i=0;i<N;i++){pos[P[i]]=i;int l=0,r=0;for(int j=0;j<i;j++)l+=P[j]>P[i];for(int j=i+1;j<N;j++)r+=P[i]>P[j];M+=r;lo[P[i]]=i-l;hi[P[i]]=i+r;}if(M%3){cout<<"UNSAT (inversion residue)\n";return 0;}M/=3;for(int j=1;j<n;j++)for(int i=0;i<2*j;i++)K[j]+=P[i]>2*j;S=M-accumulate(K.begin(),K.end(),0);if(S<0){cout<<"UNSAT (cut bound)\n";return 0;}cerr<<"n "<<n<<" M "<<M<<" slack "<<S<<" cap "<<cap<<" calls "<<maxcalls<<'\n';
 leftCand.resize(n+1);rightOK.assign(n+1,vector<uint8_t>(N+1));for(int j=1;j<n;j++)for(int q=1;q<=N;q++){if(lo[q]<=2*j-2&&2*j<=hi[q])leftCand[j].push_back(q);if(lo[q]<=2*j-1&&2*j+1<=hi[q])rightOK[j][q]=1;}
 levels.resize(n+1);levels[0].push_back({"","","",0,-1});
 for(pile=1;pile<=n;pile++){auto&src=levels[pile-1];dest=&levels[pile];seen.clear();calls=0;for(int q=1;q<=N;q++)baseNeed[q]=(pos[q]<2*pile&&q>2*pile)-(pos[q]>=2*pile&&q<=2*pile);for(par=0;par<(int)src.size();par++){previous=&src[par];mp=previous->L.size();for(ex=0;ex<=S-previous->used;ex++){if(pile==n&&ex!=0)continue;used=previous->used+ex;if(pile==n&&used!=S)continue;m=K[pile]+ex;memcpy(need,baseNeed,sizeof(need));positive=K[pile];L.clear();R.clear();ord.clear();dfs(0,0,P[2*pile-2],P[2*pile-1]);if(calls>maxcalls||dest->size()>=cap)break;}if(calls>maxcalls||dest->size()>=cap)break;}
  if(dest->size()>=cap||calls>maxcalls)truncated=true;
  cerr<<"pile "<<pile<<" states "<<dest->size()<<" calls "<<calls<<" truncated "<<truncated<<'\n';if(dest->empty()){cout<<(truncated?"UNKNOWN":"UNSAT")<<'\n';return 0;}}
 vector<string> orders(n+1);vector<int> counts(n+1);int z=0;for(int i=n;i>=1;i--){auto&s=levels[i][z];orders[i]=s.order;counts[i]=s.L.size();z=s.parent;}
 vector<vector<int>> ids(n+1);vector<pair<int,int>> ev;for(int j=1;j<n;j++)for(int k=0;k<counts[j];k++){ids[j].push_back(ev.size());ev.emplace_back(j,k);}assert((int)ev.size()==M);vector<vector<int>>adj(M);vector<int>deg(M);for(int i=1;i<=n;i++){int a=0,b=0,last=-1;for(char d:orders[i]){int e=d=='L'?ids[i-1][a++]:ids[i][b++];if(last>=0){adj[last].push_back(e);deg[e]++;}last=e;}assert(a==counts[i-1]&&b==counts[i]);}priority_queue<int,vector<int>,greater<int>> Q;for(int i=0;i<M;i++)if(!deg[i])Q.push(i);vector<int>w,p=P;while(!Q.empty()){int e=Q.top();Q.pop();int j=ev[e].first,i=2*j-2,a=p[i],b=p[i+1],c=p[i+2],d=p[i+3];assert(a>c&&b>c&&b>d);p[i]=c;p[i+1]=a;p[i+2]=d;p[i+3]=b;w.push_back(j);for(int v:adj[e])if(!--deg[v])Q.push(v);}assert((int)w.size()==M&&is_sorted(p.begin(),p.end()));cout<<"FOUND "<<n<<' '<<M<<'\n';for(int j:w)cout<<j<<' ';cout<<'\n';
}
