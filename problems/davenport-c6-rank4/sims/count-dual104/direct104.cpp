#define main swap_main
#include "swap104.cpp"
#undef main
// Exact group subset sums using the unconditional geometric m<=5 cap, without smoothing or support-minimality.
using U=uint32_t;
constexpr U MASK=(1u<<25)-1;
U lowmask[5];int add25[25][25];
void initBits(){for(int a=0;a<5;a++){for(int k=0;k<5;k++)lowmask[a]|=((1u<<a)-1)<<(5*k);}for(int a=0;a<25;a++)for(int b=0;b<25;b++)add25[a][b]=A[a][b];}
inline U shift25(U w,int lo){int a=lo%5,b=5*(lo/5);if(a)w=((w<<a)&(MASK^lowmask[a]))|((w>>(5-a))&lowmask[a]);if(b)w=((w<<b)|(w>>(25-b)))&MASK;return w;}
struct Reach{array<array<U,25>,16> w{};Reach(){w[0][0]=1;}bool contains(int g,int x)const{return (w[g][x/25]>>(x%25))&1u;}bool push(int g,int x,Reach&dst)const{if(contains(g,S[x][4]))return false;int lo=x%25,hi=x/25;dst=*this;for(int a=0;a<16;a++)for(int b=0;b<25;b++)dst.w[a^g][add25[b][hi]]|=shift25(w[a][b],lo);return true;}};
struct List {vector<uint16_t> x;int sum;};
struct Stat {long long cases=0,starts=0,nodes=0,lists=0,cap=0,suf=0,joins=0,full=0;void print(ostream&o)const{o<<cases<<","<<starts<<","<<nodes<<","<<lists<<","<<cap<<","<<suf<<","<<joins<<","<<full;}};
int target;int totalBase;int ysingle;int fiber;int lim;vector<int> dom;vector<uint16_t> cur;array<int,625> mult;vector<List> local;
void explore(const Reach& r,int start,int sum,int mx,Stat&st){st.nodes++;int n=cur.size();if(n%2==0){if(n==2*target){if(A[totalBase][sum]==0){cerr<<"unexpected all-in-one atom\n";abort();}return;}local.push_back({cur,sum});st.lists++;}if(n==lim)return;
 for(int j=start;j<(int)dom.size();j++){int x=dom[j],newmx=max(mx,mult[x]+1);int mdepth=n+1;if(mdepth>=7 && newmx>4)continue; // At least 8 extra positions needed if a prefix of length 7 is extended. A full even list of 6 allowed.
  int news=A[sum][x];if(mdepth==2*target){ // Full sequence: zero-free proper prefix + total zero suffices.
   if(A[totalBase][news]==0){cerr<<"FULL ATOM all-in-one\n";abort();}continue;}
  Reach q;if(!r.push(fiber,x,q))continue;mult[x]++;cur.push_back(x);explore(q,j,news,newmx,st);cur.pop_back();mult[x]--;
 }
}
struct Orient{int id;Key y;array<vector<int>,12>d;};
vector<Orient> load(){ifstream f("swap104-domains.txt");assert(f);string l;vector<Orient> r;while(getline(f,l)){istringstream ss(l);int src,id;string mark;ss>>src>>id>>mark;assert(mark=="Y");Key y;for(auto&x:y)ss>>x;array<vector<int>,12>d;for(int j=0;j<12;j++){int n;ss>>n;while(n--){int z;ss>>z;d[j].push_back(z);}}if(src!=0)continue;vector<int> dr;for(int a=0;a<3;a++){map<int,int> c;for(int j=0;j<4;j++)c[y[4*a+j]]++;if(c.size()==2&&c.begin()->second==2)dr.push_back(a);}assert(dr.size()>=2);for(int last=0;last<3;last++){vector<int> ab;for(int a:dr)if(a!=last)ab.push_back(a);if(ab.size()!=2)continue;Orient o;o.id=100*id+last;int rows[]={ab[0],ab[1],last};for(int a=0;a<3;a++)for(int j=0;j<4;j++){int k=4*rows[a]+j;o.y[4*a+j]=y[k];o.d[4*a+j]=d[k];}r.push_back(move(o));}}
 return r;}
using DP=array<array<bool,625>,14>;
struct Work{array<vector<List>,4> ls;array<map<pair<int,int>,vector<int>>,4> keys;array<int,4> order;array<DP,5> can;array<int,4> fids;Stat&st;Work(Stat&s):st(s){}
 bool dfs(int depth,int need,int sum,const Reach&r){st.joins++;if(need==0){if(sum==0){st.full++;return true;}return false;}if(depth==4)return false;int t=order[depth];for(auto&[key,idx]:keys[t]){auto[k,sm]=key;if(k>need)continue;int rest=D[sum][sm];if(!can[depth+1][need-k][rest])continue;for(int li:idx){auto&l=ls[t][li];Reach p=r,q;bool ok=true;for(size_t i=0;i<l.x.size();i++){if(k==need&&i+1==l.x.size()){assert(rest==0);break;}if(!p.push(fids[t],l.x[i],q)){ok=false;break;}p=q;}if(ok&&dfs(depth+1,need-k,rest,p))return true;}}return false;}
};
int run(Orient&o,Stat&st){array<pair<int,int>,4> groups;for(int a=0;a<2;a++){map<int,vector<int>> mp;for(int j=0;j<4;j++)mp[o.y[4*a+j]].push_back(4*a+j);assert(mp.size()==2);int k=0;for(auto&[x,v]:mp){assert(v.size()==2);groups[2*a+k++]={v[0],v[1]};}}
 for(int code=0;code<81;code++){st.cases++;array<int,4> M;int c=code;target=13;for(int&i:M){i=c%3;c/=3;target-=i;}Reach r,q;bool good=true;totalBase=0;
  for(int j=0;j<12;j++){int n=1;for(int i=0;i<4;i++)if(groups[i].first==j)n+=2*M[i];for(int k=0;k<n;k++){totalBase=A[totalBase][o.y[j]];if(!r.push(j+4,o.y[j],q)){good=false;break;}r=q;}if(!good)break;}if(!good)continue;st.starts++;
  Work w(st);int cap=0;bool possible=true;for(int t=0;t<4;t++){int j=t+8;w.fids[t]=j+4;fiber=j+4;ysingle=o.y[j];dom=o.d[j];sort(dom.begin(),dom.end());dom.erase(unique(dom.begin(),dom.end()),dom.end());lim=min(2*target,10);if(rowrank(dom,ysingle)<=1)lim=min(lim,6);cur.clear();local.clear();mult.fill(0);mult[ysingle]=1;explore(r,0,0,1,st);int mc=0;for(auto&l:local)mc=max(mc,int(l.x.size()/2));cap+=mc;w.ls[t]=move(local); // Each later local max at most target-1, or 3 for collinear.
   int upper=cap;for(int h=t+1;h<4;h++)upper+=rowrank(o.d[h+8],o.y[h+8])<=1?3:min(5,target);if(upper<target){possible=false;break;}}
  if(!possible||cap<target)continue;
  st.cap++;iota(w.order.begin(),w.order.end(),0);sort(w.order.begin(),w.order.end(),[&](int a,int b){return w.ls[a].size()<w.ls[b].size();});for(auto&dp:w.can)for(auto&x:dp)x.fill(false);w.can[4][0][0]=true;
  for(int t=0;t<4;t++)for(int i=0;i<(int)w.ls[t].size();i++){auto&l=w.ls[t][i];w.keys[t][{l.x.size()/2,l.sum}].push_back(i);}
  for(int k=3;k>=0;k--){for(auto&[key,idx]:w.keys[w.order[k]]){auto[n,s]=key;for(int z=0;z+n<=target;z++)for(int a=0;a<625;a++)if(w.can[k+1][z][a])w.can[k][z+n][A[a][s]]=true;}}
  int req=S[totalBase][4];if(!w.can[0][target][req])continue;st.suf++;if(w.dfs(0,target,req,r)){cerr<<"FULL atom orientation "<<o.id<<" code "<<code<<"\n";return 1;}}
 return 0;
}
int main(int argc,char**argv){init();initBits();for(int a=0;a<25;a++)for(int b=0;b<25;b++)assert(shift25(1u<<a,b)==1u<<add25[a][b]);auto os=load();cerr<<"orientations "<<os.size()<<"\n";int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):os.size();Stat all;for(int i=lo;i<hi;i++){auto&o=os[i];bool exceptional=false;for(int j=8;j<12;j++)exceptional|=o.d[j].size()>14;if(exceptional){cout<<"skip "<<i<<" "<<o.id<<"\n";continue;}Stat st;if(run(o,st))return 1;cout<<"case "<<i<<" "<<o.id<<" ";st.print(cout);cout<<"\n";cout.flush();all.cases+=st.cases;all.starts+=st.starts;all.nodes+=st.nodes;all.lists+=st.lists;all.cap+=st.cap;all.suf+=st.suf;all.joins+=st.joins;all.full+=st.full;}cerr<<"TOTAL ";all.print(cerr);cerr<<"\n";}
