// Exact backward suffix-state search for the smallest stars.
// Reuses the proved arbitrary-count domain enumeration; does not use its packing solver.
#define main threshold_main
#include "star_optimal_threshold_agent128.cpp"
#undef main
#include <climits>
constexpr int MAXN=5,MAXA=8;
struct WordSearch {
 int n,N,m,A,size;array<int,MAXN> q{},r{},stride{};array<int,MAXA> obs{},tar{},h{},D{},S{};vector<int>word;
 vector<vector<int>> dp;vector<array<int,MAXA>> weights;vector<unordered_set<string>> failed;
 long long nodes=0,prune=0,memo=0;bool memoOn=true;long long limit=0;bool stopped=false;
 void setup(vector<int> v){n=v.size();N=n-1;A=2*N;m=accumulate(v.begin(),v.end(),0);size=1;for(int i=0;i<n;i++){q[i]=v[i];stride[i]=size;size*=q[i]+1;}
  assert(n<=MAXN&&size<(1<<24)&&m*m<(1<<23)&&m<256);
  for(int i=1;i<n;i++){obs[2*(i-1)]=i;tar[2*(i-1)]=0;obs[2*(i-1)+1]=0;tar[2*(i-1)+1]=i;}for(int a=0;a<A;a++)h[a]=q[tar[a]]-1-q[obs[a]];
  array<int,MAXA> w{};for(int a=0;a<A;a++)w[a]=1;weights.push_back(w);
  for(int parity=0;parity<2;parity++){w.fill(0);for(int a=parity;a<A;a+=2)w[a]=1;weights.push_back(w);}
  for(int i=0;i<N;i++){w.fill(0);w[2*i]=w[2*i+1]=1;weights.push_back(w);}
  for(int parity=0;parity<2;parity++){w.fill(1);for(int a=parity;a<A;a+=2)w[a]=2;weights.push_back(w);}
  dp.resize(weights.size());for(auto& x:dp)x.assign(size,100000000);for(auto&x:dp)x.back()=0;
  array<int,MAXN> rr=q;
  for(int id=size-2;id>=0;id--){for(int i=0;i<n;i++){if(--rr[i]>=0)break;rr[i]=q[i];}
   array<int,MAXA> H{},L{};for(int a=0;a<A;a++){int c=rr[tar[a]],k=rr[obs[a]];H[a]=h[a]-max(c-1,0)+k;L[a]=max(0,max(c-1,0)-k);}
   for(int v=0;v<n;v++)if(rr[v]<q[v]){
    array<int,MAXA> cost=H;for(int a=0;a<A;a++)if(v!=obs[a]&&v!=tar[a])cost[a]+=L[a];
    for(int z=0;z<(int)weights.size();z++){
     auto&w=weights[z];int c=0;for(int a=0;a<A;a++)c+=w[a]*cost[a];
     for(int i=1;i<n;i++)if(v!=0&&v!=i&&rr[0]>=2&&rr[i]>=2&&L[2*(i-1)]+L[2*(i-1)+1]==0)c+=min(w[2*(i-1)],w[2*(i-1)+1]);
     dp[z][id]=min(dp[z][id],c+dp[z][id+stride[v]]);
    }
   }
  }failed.resize(m+1);
 }
 bool bound(int id,int t){
  for(int z=0;z<(int)weights.size();z++){int c=dp[z][id];for(int a=0;a<A;a++)c+=weights[z][a]*S[a];if(c>0)return false;}
  for(int a=0;a<A;a++){
   int o=obs[a],v=tar[a],B=q[o]-r[o],C=q[v]-r[v],P=C-(r[v]==0&&C>0),O=t-B-C;
   int H=h[a]-max(r[v]-1,0)+r[o];
   int lb=S[a]+(B+C)*H-P*(P-1)/2-B*P+B*(B-1)/2+O*(H+D[a]);
   if(lb>0)return false;
  }return true;
 }
 string key(int id){string x;auto add=[&](int a){x.push_back(char(a&255));x.push_back(char((a>>8)&255));x.push_back(char((a>>16)&255));};add(id);for(int a=0;a<A;a++){x.push_back(char(D[a]));add(S[a]);}return x;}
 bool dfs(int id,int t){
  nodes++;if(limit&&nodes>limit){stopped=true;return false;}if(!bound(id,t)){prune++;return false;}if(t==0)return true;
  string k;if(memoOn){k=key(id);if(failed[t].count(k)){memo++;return false;}}
  array<int,MAXA> oldD=D,oldS=S,H{};for(int a=0;a<A;a++)H[a]=h[a]-max(r[tar[a]]-1,0)+r[obs[a]];
  for(int v=0;v<n;v++)if(r[v]<q[v]){
   bool sym=false;if(v>1)for(int w=1;w<v;w++)if(q[v]==q[w]&&r[v]==r[w]&&D[2*(v-1)]==D[2*(w-1)]&&D[2*(v-1)+1]==D[2*(w-1)+1]&&S[2*(v-1)]==S[2*(w-1)]&&S[2*(v-1)+1]==S[2*(w-1)+1]){sym=true;break;}if(sym)continue;
   for(int a=0;a<A;a++){
    S[a]+=H[a]+((v!=obs[a]&&v!=tar[a])?D[a]:0);
    if(v==obs[a])D[a]=max(0,D[a]-1);else if(v==tar[a]&&r[v]>0)D[a]++;
   }r[v]++;word.push_back(v);
   if(dfs(id+stride[v],t-1))return true;
   word.pop_back();r[v]--;D=oldD;S=oldS;if(stopped)return false;
  }
  if(memoOn)failed[t].insert(move(k));return false;
 }
 bool solve(vector<int> v,long long lim=0){limit=lim;setup(v);bool b=dfs(0,m);if(b){reverse(word.begin(),word.end());printf("WITNESS");for(int a:word)printf(" %d",a);puts("");for(int a=0;a<A;a++){int last=-1;for(int t=0;t<m;t++)if(word[t]==tar[a])last=t;int u=0,J=-100000,delta=0;vector<int>H;for(int t=0;t<m;t++){u+=(word[t]==tar[a]&&t!=last)-(word[t]==obs[a]);H.push_back(u);}for(int t=m-1;t>=0;t--){J=max(J,H[t]);delta+=(word[t]==obs[a]||word[t]==tar[a])?H[t]:J;}assert(delta==S[a]&&delta<=0);printf(" arc %d->%d %d",obs[a],tar[a],delta);}puts("");}return b;}
};
int main(int argc,char**argv){
 assert(argc==4);int n=atoi(argv[1]),minm=atoi(argv[2]),maxm=atoi(argv[3]);assert(n>=3&&n<=5);
 vector<vector<int>> all;for(auto d:domains(n,minm)){if(d.m>maxm)continue;vector<int>q;genq(d,n-1,d.lo,d.m-d.p,q,[&](vector<int> v){v.insert(v.begin(),d.p);all.push_back(v);});}
 sort(all.begin(),all.end(),[](auto&a,auto&b){return accumulate(a.begin(),a.end(),0)>accumulate(b.begin(),b.end(),0);});
 long long total=0,nodes=0,stops=0,hits=0,states=0,memo=0;map<int,int> lens;
 for(auto&v:all){int m=accumulate(v.begin(),v.end(),0);WordSearch e;bool b=e.solve(v,0);total++;nodes+=e.nodes;states+=e.size;memo+=e.memo;
  if(b||e.stopped){printf("RESULT n=%d m=%d counts",n,m);for(int a:v)printf(" %d",a);printf(" feasible=%d stopped=%d nodes=%lld\n",b,e.stopped,e.nodes);fflush(stdout);}if(b){hits++;lens[m]++;}if(e.stopped)stops++;
 }
 printf("FINAL n=%d cases=%lld nodes=%lld states=%lld memo=%lld hits=%lld stops=%lld\n",n,total,nodes,states,memo,hits,stops);for(auto [m,k]:lens)printf(" m%d:%d",m,k);puts("");
 assert(stops==0);
 if(n==3&&minm==21&&maxm>=100)assert(total==3162&&nodes==11686764&&states==40836649&&hits==0);
 if(n==4&&minm==15&&maxm>=61){assert(total==770&&nodes==257593&&states==13989713&&hits==5);assert(lens.size()==4&&lens[15]==2&&lens[18]==1&&lens[19]==1&&lens[20]==1);}
 if(n==5&&minm==15&&maxm==19){assert(total==17&&nodes==1724&&states==27768&&hits==6);assert(lens.size()==4&&lens[16]==2&&lens[17]==2&&lens[18]==1&&lens[19]==1);}
}
