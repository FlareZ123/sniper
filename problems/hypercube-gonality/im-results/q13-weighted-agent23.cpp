#include <sstream>
#include <fstream>
#define main q13_initial_main
#include "q13-recursive-agent23.cpp"
#undef main
constexpr int V=1<<m;
using Mask=bitset<V>;
Mask supers[V],gm[m+1];
Face upper[m+1];
vector<int> bygrade[m+1];
vector<int> shiftpred[V],subpred[V];
int in[V];
bool closure_test(const vector<int>& F,bool verbose);
I shapes=0,shapecheap=0,shapedual=0,shapejoint=0,shaperes=0;
void init_shapes(){
 for(int x=0;x<V;x++){int z=__builtin_popcount(unsigned(x));gm[z].set(x);bygrade[z].push_back(x);int rest=(V-1)^x;for(int y=rest;;y=(y-1)&rest){supers[x].set(x|y);if(!y)break;}for(int i=0;i<m;i++)if(x&(1<<i)){subpred[x].push_back(x^(1<<i));if(i+1<m&&!(x&(1<<(i+1))))shiftpred[x].push_back(x^(3<<i));}}
 for(int z=0;z<=m;z++)reverse(bygrade[z].begin(),bygrade[z].end());
}
void set_upper(int k,const Mask& U){upper[k].fill(0);for(int z=k;z<=m;z++)upper[k][z]=(U&gm[z]).count();}
Face exact_L(int k){Face l{};for(int z=0;z<=n;z++){int a=z-k-1,b=z-k-1;if(z<=m)l[z]+=a<=0?bin(m,z):upper[a][z];if(z>=1)l[z]+=b<=0?bin(m,z-1):upper[b][z-1];}return l;}
int edgecost(const Face& l,int i,int b){
 int v=max(0,l[i]-b);
 if(i>0)v+=max(0,(n-i+1)*l[i-1]-i*b);
 if(i<n)v+=max(0,(i+1)*l[i+1]-(n-i)*b);
 return v;
}
int edgeDP(const Face& l,const Face& l0,int la,int mu,int den,bool adj){
 const int POS=1000000000;array<int,400>a{},b{};int prev=n;a.fill(POS);
 a[n]=den*(edgecost(l,0,1)+edgecost(l,1,n))+la*(n+n*(n-2))+mu*(n+1);
 for(int i=2;i<=H;i++){
  for(int j=prev-1;j>=0;j--)a[j]=min(a[j],a[j+1]);
  int top=gradecap[i];b.fill(POS);
  for(int q=l0[i];q<=top;q++){int j=adj?need[i][q]:0;if(j>prev||a[j]==POS)continue;b[q]=a[j]+den*edgecost(l,i,q)+(la*(n-2*i)+mu)*q;}
  a.swap(b);prev=top;
 }
 int v=*min_element(a.begin(),a.begin()+prev+1);if(v==POS)return INF;
 for(int i=H+1;i<=n;i++)v+=den*edgecost(l,i,0);
 v-=la*d+mu*cap[n];return v>=0?(v+den-1)/den:v/den;
}
I EDGE1=2*2054,EDGE2=39*2054; // common denominator 698; edge1 denominator 349
bool edgecloses(const Face& l0,const Face& l1,int r){
 int a=0,b=0;for(int z=0;z<=n;z++){a+=edgecost(l0,z,gradecap[z]);b+=edgecost(l1,z,gradecap[z]);}
 if(I(a)*349>=EDGE1*r||I(b)*698>=EDGE2*r)return true;
 for(int j=0;j<=1;j++){
  const Face& l=j?l1:l0;I num=j?EDGE2:EDGE1;int den=j?698:349;
  for(int la:{0,1,2,4,8,12,16,24,32,48,64})for(int mu:{0,4,8,16,24,32,48,64,96,128}){
   if(I(edgeDP(l,l0,la,mu,16,true))*den>=num*r)return true;
  }
 }
 return false;
}
void check_shape(const vector<int>& F){
 ++shapes;int r=F.size();Face l0=exact_L(0);int sz=accumulate(l0.begin(),l0.end(),0);if(excess(l0)>0)return;int cut=0,rem=cap[n]-sz;for(int i=0;i<=n;i++){if(l0[i]>gradecap[i])return;cut+=(n-2*i)*l0[i];}for(int i=H;i>n/2;i--){int add=min(rem,gradecap[i]-l0[i]);cut+=(n-2*i)*add;rem-=add;}if(cut>d)return;++shapecheap;
 for(int k=1;k<n;k++){if(M[k]*r>I(N)*scale)break;Face l=exact_L(k);if(I(excess(l))*scale>=M[k]*r)return;for(int la:{0,1,2,3,4,6,8,12,16,24,32})for(int mu:{0,2,4,6,8,12,16,24,32,48,64})if(I(dual(l,l0,la,mu,16))*scale>=M[k]*r)return;}
 ++shapedual;
 for(int k=1;k<n;k++){if(M[k]*r>I(N)*scale)break;Face l=exact_L(k);for(int la:{0,1,2,3,4,6,8,12,16,24,32})for(int mu:{0,2,4,6,8,12,16,24,32,48,64})if(I(joint(l,l0,la,mu,16))*scale>=M[k]*r)return;}
 ++shapejoint;
 if(edgecloses(l0,exact_L(1),r))return;
 if(closure_test(F,false))return;
 ++shaperes;cout<<"unclosed";for(int v:F)cout<<' '<<v;cout<<endl;
}
void shapes_of(const Face&f){
 vector<int> F={0};in[0]=1;Mask U;for(int i=m-f[1];i<m;i++){F.push_back(1<<i);in[1<<i]=1;U|=supers[1<<i];}set_upper(0,supers[0]);set_upper(1,U);
 function<void(int)> grade=[&](int k){
  if(k>linkH||f[k]==0){for(int i=k;i<=m;i++)upper[i].fill(0);check_shape(F);return;}
  vector<int> allowed;for(int x:bygrade[k]){bool ok=true;for(int y:subpred[x])if(!in[y]){ok=false;break;}if(ok)allowed.push_back(x);}
  function<void(int,int,Mask)> choose=[&](int start,int left,Mask U){
   if(left==0){set_upper(k,U);grade(k+1);return;}
   for(int i=start;i+left<=int(allowed.size());i++){
    int x=allowed[i];bool ok=true;for(int y:shiftpred[x])if(!in[y]){ok=false;break;}if(!ok)continue;F.push_back(x);in[x]=1;choose(i+1,left-1,U|supers[x]);in[x]=0;F.pop_back();
   }
  };choose(0,f[k],Mask{});
 };grade(2);for(int x:F)in[x]=0;
}
constexpr int BV=1<<n;
using BigMask=bitset<BV>;
BigMask ideal[BV],bgrade[n+1],bprefix[n+1],baseAllowed;
vector<int> bpred[BV],baseVertices;
int wt[BV];
I filterClosed=0,flowClosed=0,flowResidual=0,flowCalls=0;
struct Flow {
 struct Edge {int to,rev;I cap;};
 vector<vector<Edge>> g;vector<int> level,it;
 Flow(int n):g(n),level(n),it(n){}
 void add(int u,int v,I c){g[u].push_back({v,int(g[v].size()),c});g[v].push_back({u,int(g[u].size())-1,0});}
 bool bfs(int s,int t){fill(level.begin(),level.end(),-1);queue<int>q;q.push(s);level[s]=0;while(!q.empty()){int u=q.front();q.pop();for(auto&e:g[u])if(e.cap>0&&level[e.to]<0){level[e.to]=level[u]+1;q.push(e.to);}}return level[t]>=0;}
 I dfs(int u,int t,I c){if(u==t)return c;for(int&i=it[u];i<int(g[u].size());i++){auto&e=g[u][i];if(e.cap>0&&level[e.to]==level[u]+1){I r=dfs(e.to,t,min(c,e.cap));if(r){e.cap-=r;g[e.to][e.rev].cap+=r;return r;}}}return 0;}
 I run(int s,int t){I ans=0;while(bfs(s,t)){fill(it.begin(),it.end(),0);while(I f=dfs(s,t,I(1)<<50))ans+=f;}return ans;}
};
bool mandatory_feasible(const BigMask& J){
 int sz=J.count();if(sz>cap[n])return false;
 int rem=cap[n]-sz,cut=0,pc=0;Face l{};
 for(int i=0;i<=H;i++){int b=(J&bgrade[i]).count();l[i]=b;pc+=b;if(b>gradecap[i]||pc>cap[i])return false;cut+=(n-2*i)*b;}
 if(pc!=sz)return false;
 for(int i=H;i>n/2;i--){int add=min(rem,gradecap[i]-l[i]);cut+=(n-2*i)*add;rem-=add;}
 return cut<=d;
}
void init_ideals(){
 for(int z=0;z<=n;z++)for(int x=BV-1;x>=0;x--)if(__builtin_popcount(unsigned(x))==z){
  bgrade[z].set(x);wt[x]=n-2*z;ideal[x].set(x);for(int i=0;i<n;i++)if(x&(1<<i)){bpred[x].push_back(x^(1<<i));if(i+1<n&&!(x&(1<<(i+1))))bpred[x].push_back(x^(3<<i));}
  for(int y:bpred[x])ideal[x]|=ideal[y];
 }
 for(int i=0;i<=n;i++)bprefix[i]=bgrade[i]|(i?bprefix[i-1]:BigMask{});
 for(int x=0;x<BV;x++)if(mandatory_feasible(ideal[x])){baseAllowed.set(x);baseVertices.push_back(x);}
 cerr<<"globally allowed "<<baseVertices.size()<<endl;
}
// Returns exact maximum of integer weighted closure, with T mandatory.
I flowbound(const vector<int>& verts,const BigMask& T,const vector<int>& dist,const vector<int>& ew1,const vector<int>& ew2,int a,int b,int c,int e1,int e2,int la,int mu){
 ++flowCalls;I pos=0;const I BIG=I(1)<<50;Flow g(BV+2);
 for(int x:verts){I val=I(a)*(dist[x]<=1)+I(b)*(dist[x]<=2)+I(c)*(dist[x]<=3)+I(e1)*ew1[x]+I(e2)*ew2[x]-I(la)*wt[x]-mu;
  if(val>0){g.add(BV,x,val);pos+=val;}else if(val<0)g.add(x,BV+1,-val);
  if(T[x])g.add(BV,x,BIG);
  for(int y:bpred[x])g.add(x,y,BIG);
 }
 assert(pos<BIG);return pos-g.run(BV,BV+1);
}
bool closure_test(const vector<int>& F,bool verbose=false){
 int r=F.size();vector<int> df(V,INF);queue<int>q;for(int x:F){df[x]=0;q.push(x);}while(!q.empty()){int x=q.front();q.pop();for(int i=0;i<m;i++){int y=x^(1<<i);if(df[y]>df[x]+1){df[y]=df[x]+1;q.push(y);}}}
 vector<int> dist(BV);BigMask T,nb[4];int low[4]={},limit[4]={};for(int x=0;x<BV;x++){dist[x]=max(0,df[x>>1]-(1-(x&1)));for(int k=0;k<=3;k++)if(dist[x]<=k)nb[k].set(x);}T=nb[0];vector<int> ew1(BV),ew2(BV);int total1=0,total2=0;
 for(int x=0;x<BV;x++)if(!T[x]){ew2[x]=nb[1][x];for(int i=0;i<n;i++){int y=x^(1<<i);ew1[x]+=T[y];ew2[x]+=nb[1][y];}total1+=ew1[x];total2+=ew2[x];}
 int lowE1=max(0,total1-int((2*I(2054)*r-1)/349));int lowE2=max(0,total2-int((39*I(2054)*r-1)/698));
 if(!mandatory_feasible(T)){++filterClosed;return true;}
 for(int k=1;k<=3;k++){limit[k]=(M[k]*r-1)/scale;low[k]=max(0,int(nb[k].count())-limit[k]);if(low[k]>cap[n]){++filterClosed;return true;}}
 BigMask allowed;vector<int> verts;
 for(int x:baseVertices){BigMask J=ideal[x]|T;if(!mandatory_feasible(J))continue;bool ok=true;for(int k=1;k<=3;k++)if((J&~nb[k]).count()>unsigned(cap[n]-low[k])){ok=false;break;}if(!ok)continue;allowed.set(x);verts.push_back(x);}
 if((T&~allowed).any()){++filterClosed;return true;}
 for(int x:verts)for(int y:bpred[x])assert(allowed[y]);
 int ae1=0,ae2=0;for(int x:verts){ae1+=ew1[x];ae2+=ew2[x];}if(ae1<lowE1||ae2<lowE2){++filterClosed;return true;}
 for(int k=1;k<=3;k++){
  if((allowed&nb[k]).count()<unsigned(low[k])){++filterClosed;return true;}
  int def=0;for(int z=0;z<=n;z++)def+=int((nb[k]&bgrade[z]).count())-min(gradecap[z],int((nb[k]&allowed&bgrade[z]).count()));if(def>limit[k]){++filterClosed;return true;}
 }
 auto check=[&](int a,int b,int c,int e1,int e2,int la,int mu){I v=flowbound(verts,T,dist,ew1,ew2,a,b,c,e1,e2,la,mu);I need=I(a)*low[1]+I(b)*low[2]+I(c)*low[3]+I(e1)*lowE1+I(e2)*lowE2-I(la)*d-I(mu)*cap[n];if(v<need){++flowClosed;if(verbose)cerr<<"closed r="<<r<<" allowed="<<verts.size()<<" margin="<<need-v<<" weights "<<a<<' '<<b<<' '<<c<<' '<<e1<<' '<<e2<<' '<<la<<' '<<mu<<endl;return true;}return false;};
 for(auto w:vector<array<int,5>>{{2,4,0,1,0},{2,5,0,1,0},{16,33,0,9,0},{38,91,0,23,0},{141,209,0,70,0},{2,3,0,1,0},{1,0,0,1,0},{0,1,0,1,0},{1,1,0,1,0},{1,2,0,1,0},{3,2,0,1,0},{1,0,0,0,1},{0,1,0,0,1},{2,3,0,1,1},{2,3,0,1,2},{2,3,0,2,0},{1,2,0,0,1},{1,2,0,0,2},{1,2,1,1,0}}){if(check(w[0],w[1],w[2],0,0,w[3],w[4]))return true;}
 for(auto w:vector<array<int,7>>{{0,0,0,0,1,1,0},{0,0,0,0,2,1,0},{0,0,0,0,3,2,0},{0,0,0,0,1,2,0},{0,0,0,1,1,1,0},{0,0,0,2,3,2,0},{0,2,0,0,1,1,0},{0,3,0,0,1,1,0},{0,0,0,2,0,1,0},{0,0,0,1,0,1,0},{2,4,0,0,1,2,0},{0,0,0,1,2,1,0},{0,0,0,1,2,2,0},{0,0,0,1,3,2,0},{0,0,0,1,4,3,0},{0,0,0,0,1,1,1},{0,0,0,0,2,1,1}}){if(check(w[0],w[1],w[2],w[3],w[4],w[5],w[6]))return true;}
 ++flowResidual;if(verbose){cerr<<"FAILED rank="<<r<<" allowed="<<verts.size()<<" N="<<T.count()<<','<<nb[1].count()<<','<<nb[2].count()<<','<<nb[3].count()<<" low="<<low[1]<<','<<low[2]<<','<<low[3]<<endl;cout<<"unclosed";for(int x:F)cout<<' '<<x;cout<<endl;}
 return false;
}
int harper_lower(int a,int b){
 if(!b)return 0;int sum=0;for(int z=0;z<=a;z++){int c=bin(a,z);if(b<=sum+c)return sum+c+kk(a-z,b-sum,1);sum+=c;}assert(false);return -1;
}
void verify_weighted(){
 vector<int>K={0,0};
 for(int a=1;a<=m;a++){
  int half=1<<(a-1);vector<int> J(2*half+1,-1),h(half+1);for(int b=0;b<=half;b++)h[b]=harper_lower(a-1,b);
  for(int x=0;x<=half;x++)for(int y=0;y<=x;y++)if(K[x]>=0&&K[y]>=0&&x>=h[y])J[x+y]=max(J[x+y],K[x]+K[y]+a*y);
  K.swap(J);for(int z:K)assert(z>=0);
 }
 int pmax=(4097*67-299)/(299-67);assert(pmax==1181);
 for(int s=1;s<=pmax;s++)assert(2*K[s]<=55*s);
 assert(11*2054>=2*30*349&&39*2054>=6*30*349);
 for(int chips=2;chips<=13;chips++)for(int k=0;k<=6;k++)for(int x=0;x<=k;x++)for(int A=2*x;A<=min(chips*x,n-2*(k-x));A++){
  int y=bin(n-A-2*(k-x),2)/3;
  int lhs=6*349*(9*A-8*x)+2054*(chips-1)*y;
  for(int h=2;h<=6;h++)lhs+=2054*(60/h)*min(h,max(0,chips-h));
  int rhs=2054*60*(chips-1)+(k>=2?8*60*(2*k*(k-1)-55):0);
  assert(lhs<=rhs);
 }
}
void init_all(){
 fill(minex,minex+700,1000000000);
 for(int i=0;i<=MAXN;i++)for(int j=0;j<=i;j++)C[i][j]=(j==0||j==i)?1:C[i-1][j-1]+C[i-1][j];
 edge_bounds();for(int i=1;i<=H;i++){lo[i].resize(bin(n,i)+1);for(int q=0;q<=bin(n,i);q++)lo[i][q]=kk(i,q,1);}
 for(int i=1;i<=n;i++){need[i].resize(bin(n,i)+1);for(int b=0;b<=bin(n,i);b++)need[i][b]=max(kk(i,b,1),(i*b+n-i)/(n-i+1));}
 capacities();assert(t==1363&&H==10&&cap[n]==1356);constants(2054,349);verify_weighted();
 for(int k=0;k<=m;k++)for(int i=0;i<=m-k;i++){up[k][i].resize(bin(m,i)+1);for(int q=0;q<=bin(m,i);q++)up[k][i][q]=kk(m-i,q,k);}
 for(int a=0;a<=m;a++)for(int k=0;k<=a;k++)for(int i=1;i<=a-k;i++){active_up[a][k][i].resize(bin(a,i)+1);for(int q=0;q<=bin(a,i);q++)active_up[a][k][i][q]=kk(a-i,q,k);}
 init_shadows();use_two=true;
}
vector<Face> base_stage(){
 Face f{};f[0]=1;enumerate(f,1,1);
 assert(all==16889943&&active_fit==3591913&&cheapfit==1904798&&dualfail==15458&&singlefail==3685&&pending.size()==3545);
 assert(67*minnum>=299*minr);
 cout<<"profiles="<<all<<" cheap="<<cheapfit<<" vertex-res="<<pending.size()<<" density="<<minnum<<'/'<<minr<<endl;
 return pending;
}
vector<Face> edge_stage(const vector<Face>& base){
 assert(base.size()==3545);vector<Face> out;
 for(const Face& f:base){int r=accumulate(f.begin(),f.end(),0);invalid=false;Face l0=active_L(f,0),l1=active_L(f,1);if(!invalid&&!edgecloses(l0,l1,r))out.push_back(f);}
 cout<<"edge-res="<<out.size()<<endl;assert(out.size()==2606);return out;
}
vector<Face> read_profiles(const char* path){ifstream file(path);assert(file);vector<Face> profiles;string line;while(getline(file,line)){if(line.rfind("res ",0)!=0)continue;istringstream ss(line.substr(4));Face f{};for(int i=0;i<=linkH;i++){if(!(ss>>f[i]))throw runtime_error("invalid profile");}profiles.push_back(f);}return profiles;}
void print_profiles(const vector<Face>& profiles){for(const Face& f:profiles){cout<<"res";for(int i=0;i<=linkH;i++)cout<<' '<<f[i];cout<<endl;}}
void shape_stage(const vector<Face>& profiles,int batch){
 assert(profiles.size()==2606);init_shapes();init_ideals();
 int first=batch<0?0:400*batch,last=batch<0?2606:min(2606,first+400);assert(first>=0&&first<last);
 for(int i=first;i<last;i++){shapes_of(profiles[i]);if(i%100==99)cerr<<i+1<<" profiles; shapes="<<shapes<<" flow="<<flowClosed<<" res="<<shaperes<<endl;}
 cout<<"range "<<first<<' '<<last<<" shapes="<<shapes<<" cheap="<<shapecheap<<" dual="<<shapedual<<" joint="<<shapejoint<<" filter="<<filterClosed<<" flow="<<flowClosed<<" res="<<shaperes<<" calls="<<flowCalls<<endl;
 I es[]={15918,14458,38062,92710,155406,428693,1196598};
 I ed[]={307,247,2056,840,99,45,1},ej[]={9,34,97,39,1,1,1},ef[]={4,3,33,23,1,1,1};
 assert(shaperes==0&&shapecheap==shapes&&filterClosed==0);
 if(batch<0){assert(shapes==1941845&&shapedual==3595&&shapejoint==182&&flowClosed==66);}else{assert(batch<=6);assert(shapes==es[batch]&&shapedual==ed[batch]&&shapejoint==ej[batch]&&flowClosed==ef[batch]);}
}
int main(int argc,char**argv){
 init_all();
 if(argc==1){shape_stage(edge_stage(base_stage()),-1);return 0;}
 string mode=argv[1];
 if(mode=="base"&&argc==2){print_profiles(base_stage());return 0;}
 if(mode=="edges"&&argc==3){print_profiles(edge_stage(read_profiles(argv[2])));return 0;}
 if(mode=="shapes"&&argc==4){int batch=atoi(argv[3]);assert(batch>=0&&batch<=6);shape_stage(read_profiles(argv[2]),batch);return 0;}
 cerr<<"usage: checker [base | edges BASE_OUTPUT | shapes EDGE_OUTPUT BATCH]\n";return 1;
}
