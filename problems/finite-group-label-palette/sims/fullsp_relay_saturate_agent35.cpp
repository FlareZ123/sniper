// Agent35: full S/P plus thin-middle rigid relay closure; optionally seeded by ordinary certificate.
// Row algebra and rectangle primitives adapted from exact A85 sources.
#define main wire_main
#include "wire_general_agent85.cpp"
#undef main
#include <fstream>
#include <sstream>
#include <thread>
#include <atomic>
#include <chrono>
#include <numeric>
#include <iostream>
#include <memory>
#include <unordered_map>
#include <limits>
using namespace std;
struct Proof;
using Why=shared_ptr<const Proof>;
struct Proof {char op; int arg; Why a,b;};
Why makewhy(char op,int arg,Why a={},Why b={}){return make_shared<Proof>(Proof{op,arg,move(a),move(b)});}
struct R{T t;bool fresh;int pop;Why why;};
struct Family{array<array<vector<R>,4096>,3> x;};
Family F;
int pop(T const&t){int n=0;for(U x:t.x)n+=__builtin_popcount(x);return n;}
int put(Family&f,int kind,int key,const T&t,bool fresh=true,Why why={}){auto&v=f.x[kind][key];for(auto&a:v)if(sub(a.t,t))return 0;size_t w=0;for(size_t i=0;i<v.size();i++)if(!sub(t,v[i].t)){if(w!=i)v[w]=move(v[i]);++w;}v.resize(w);v.push_back({t,fresh,pop(t),move(why)});return 1;}
void readcert(const char*path){ifstream in(path);string line;getline(in,line);if(line.empty())throw runtime_error("empty cert");if(line[0]=='W'||line[0]=='P')in.seekg(0);while(getline(in,line)){istringstream s(line);char c;int key;s>>c>>key;T t;for(U &x:t.x){int j;s>>j;x=j;}put(F,c=='P'?1:c=='H'?2:0,key,t,false);if(c=='W')put(F,2,key,t,true);}}
void seedfull(bool empty){initpairs();if(empty){T e;for(auto&x:e.x)x=1;for(int c=0;c<2;c++)put(F,0,tk({0,0,0,0,c,0,0,0,0,0,0}),e,true);}for(const Pair&P:pairs){T e;for(int s=0;s<4;s++)for(int t=0;t<4;t++)if(!P.g||s!=t)for(auto [x,y]:P.vals)e.x[4*s+t]|=1u<<(4*x+y);put(F,0,tk({P.p,P.p,P.m,P.m,P.c,P.g,P.g,0,P.s,P.e^P.s,0}),e,true);}}
struct Node{T lo,hi,first;Why why;int l=-1,r=-1,n=0,fresh=0,loPop=0;};vector<Node> nodes;array<array<int,4096>,3> roots;
int build(vector<R>&v,int a,int b,bool top=true){if(a==b)return -1;Node u;for(U &x:u.lo.x)x=65535;u.first=v[a].t;u.why=v[a].why;u.n=b-a;for(int i=a;i<b;i++){for(int j=0;j<16;j++){u.lo.x[j]&=v[i].t.x[j];u.hi.x[j]|=v[i].t.x[j];}u.fresh+=v[i].fresh;}u.loPop=pop(u.lo);int id=nodes.size();nodes.push_back(u);if(b-a==1)return id;
 int mid=-1;if(top&&u.fresh&&u.fresh<u.n){auto it=partition(v.begin()+a,v.begin()+b,[](R const&r){return !r.fresh;});mid=it-v.begin();}
 else {array<int,256> count{};for(int j=0;j<16;j++){U diff=u.lo.x[j]^u.hi.x[j];while(diff){int bit=__builtin_ctz(diff);diff&=diff-1;int n=0;for(int i=a;i<b;i++)n+=(v[i].t.x[j]>>bit)&1;count[16*j+bit]=n;}}int best=-1,bal=-1;for(int bit=0;bit<256;bit++){int n=count[bit];if(n&&n<b-a&&min(n,b-a-n)>bal){best=bit;bal=min(n,b-a-n);}}if(best<0){nodes[id].n=1;nodes[id].fresh=(u.fresh>0);return id;}auto it=partition(v.begin()+a,v.begin()+b,[&](R const&r){return (r.t.x[best/16]>>(best%16)&1)==0;});mid=it-v.begin();}
 if(mid<=a||mid>=b)throw runtime_error("bad split");int l=build(v,a,mid,false),r=build(v,mid,b,false);nodes[id].l=l;nodes[id].r=r;return id;}
void buildall(){nodes.clear();long long n=0;for(int kind=0;kind<3;kind++)for(int k=0;k<4096;k++)n+=F.x[kind][k].size();nodes.reserve(2*n);for(int kind=0;kind<3;kind++)for(int k=0;k<4096;k++){auto&v=F.x[kind][k];roots[kind][k]=build(v,0,v.size());}}
bool covers(int id,const T&t){if(id<0)return false;const Node&u=nodes[id];if(!sub(u.lo,t))return false;if(sub(u.first,t))return true;if(u.l<0)return false;return covers(u.l,t)||covers(u.r,t);}
bool covered(Family&f,int kind,int key,const T&t){if(covers(roots[kind][key],t))return true;for(auto&r:f.x[kind][key])if(sub(r.t,t))return true;return false;}
uint8_t rowprod[4][65536][16];
void initprod(){for(int sh=0;sh<4;sh++)for(int b=0;b<65536;b++)for(int x=1;x<16;x++){int y=__builtin_ctz(x),q=(sh-y)&3;rowprod[sh][b][x]=rowprod[sh][b][x&(x-1)]|((b>>(4*q))&15);}}
inline U mult(U a,U b,int sh){if(!a||!b)return 0;auto*r=rowprod[sh][b];return r[a&15]|(r[(a>>4)&15]<<4)|(r[(a>>8)&15]<<8)|(r[(a>>12)&15]<<12);}
void getser(T const&A,T const&B,int carry,int todo,array<T,3>&out){for(int s=0;s<4;s++)for(int t=0;t<4;t++){int l=0,n=0,f=0;for(int u=0;u<4;u++){U a=A.x[4*s+u],b=B.x[4*u+t];if(!a||!b)continue;int sh=(u-carry)&3;if((todo&1)&&l!=65535)l|=mult(a,b,sh);if((todo&2)&&n!=65535)n|=mult(a,b,(sh+2)&3);if((todo&4)&&f!=65535)f|=mult(a,b,(sh+1)&3)|mult(a,b,(sh+3)&3);if((!(todo&1)||l==65535)&&(!(todo&2)||n==65535)&&(!(todo&4)||f==65535))break;}out[0].x[4*s+t]=l;out[1].x[4*s+t]=n;out[2].x[4*s+t]=f;}}
T getpar(T const&A,T const&B,int cx,int cy){T t;for(int i=0;i<16;i++){U a=A.x[i],b=B.x[i];t.x[i]=__builtin_popcount(a)+__builtin_popcount(b)>16?65535:conv(a,b,cx,cy);}return t;}
bool legalser(K A,K B){return (A.q^B.p)==pi&&A.n+B.m<=1&&(A.g||B.g);}
bool legalpar(K A,K B){return A.c==B.c&&A.d+B.d<=1&&A.m+B.m<=1&&A.n+B.n<=1;}
int keyser(K A,K B,int l){int c=A.c*((B.k+1)&1);return tk({A.p,B.q,A.m,B.n,A.c^B.c,0,A.g&B.g,(A.k+B.k+1)%modk,A.a^B.a^c^(l==1),A.b^B.b^c^(l==2),A.f|B.f|(l==2)});}
int keypar(K A,K B){return tk({A.p^B.p,A.q^B.q,A.m|B.m,A.n|B.n,A.c,A.d|B.d,A.g|B.g,(A.k+B.k)%modk,A.a^B.a,A.b^B.b,A.f|B.f});}
struct Stats{uint64_t nodes=0,leaves=0,pairs=0,coverage=0,added=0;};
int gain(const Node&u){if(u.l<0)return -1;const Node&l=nodes[u.l],&r=nodes[u.r];return (l.loPop-u.loPop)+(r.loPop-u.loPop);}
bool splitA(Node const&A,Node const&B){return B.l<0||(A.l>=0&&(gain(A)>gain(B)||(gain(A)==gain(B)&&A.n>=B.n)));}
uint64_t paircount(Node const&A,Node const&B){return uint64_t(A.n)*B.n-uint64_t(A.n-A.fresh)*(B.n-B.fresh);}
void serrec(Family&out,Stats&st,int ia,int ib,int carry,array<int,3>const&ks,int todo,int dest){const Node&A=nodes[ia],&B=nodes[ib];uint64_t pairs=paircount(A,B);if(!pairs)return;++st.nodes;array<T,3> m;getser(A.lo,B.lo,carry,todo,m);int fail=0;for(int l=0;l<3;l++)if(todo>>l&1){if(covered(out,dest,ks[l],m[l]))st.coverage+=pairs;else fail|=1<<l;}if(!fail)return;if(A.l<0&&B.l<0){++st.leaves;for(int l=0;l<3;l++)if(fail>>l&1){st.added+=put(out,dest,ks[l],m[l],true,makewhy('S',l,A.why,B.why));st.coverage+=pairs;}return;}if(splitA(A,B)){serrec(out,st,A.l,ib,carry,ks,fail,dest);serrec(out,st,A.r,ib,carry,ks,fail,dest);}else{serrec(out,st,ia,B.l,carry,ks,fail,dest);serrec(out,st,ia,B.r,carry,ks,fail,dest);}}
void parrec(Family&out,Stats&st,int ia,int ib,int cx,int cy,int k){const Node&A=nodes[ia],&B=nodes[ib];uint64_t pairs=paircount(A,B);if(!pairs)return;++st.nodes;T m=getpar(A.lo,B.lo,cx,cy);if(covered(out,1,k,m)){st.coverage+=pairs;return;}if(A.l<0&&B.l<0){++st.leaves;st.added+=put(out,1,k,m,true,makewhy('P',0,A.why,B.why));st.coverage+=pairs;return;}if(splitA(A,B)){parrec(out,st,A.l,ib,cx,cy,k);parrec(out,st,A.r,ib,cx,cy,k);}else{parrec(out,st,ia,B.l,cx,cy,k);parrec(out,st,ia,B.r,cx,cy,k);}}

void reverse_fresh(Family&out){for(int kind=0;kind<2;kind++)for(int k=0;k<4096;k++)for(auto&a:F.x[kind][k])if(a.fresh){T b;for(int s=0;s<4;s++)for(int t=0;t<4;t++)b.x[4*t+s]=transpose[a.t.x[4*s+t]];K A=tdec(k);A.a^=A.c*(A.k&1);A.b^=A.c*(A.k&1);swap(A.p,A.q);swap(A.m,A.n);if(!covered(out,kind,tk(A),b))put(out,kind,tk(A),b,true,makewhy('R',0,a.why));}}
void seedSP(){initpairs();for(const Pair&P:pairs){T e;for(int s=0;s<4;s++)for(int t=0;t<4;t++)if(!P.g||s!=t)for(auto [x,y]:P.vals)e.x[4*s+t]|=1u<<(4*x+y);int k=tk({P.p,P.p,P.m,P.m,P.c,P.g,P.g,0,P.s,P.e^P.s,0});int arg=P.g+2*P.m+4*P.c+8*P.s;for(int kind=0;kind<2;kind++)put(F,kind,k,e,true,makewhy('E',arg));}}
void snapshot(string name,int round,uint64_t tests){FILE*f=fopen(name.c_str(),"w");if(!f)throw runtime_error("cannot write snapshot");long long n[2]={};for(int kind=0;kind<2;kind++)for(int k=0;k<4096;k++)n[kind]+=F.x[kind][k].size();fprintf(f,"DONE pi=%d S=%lld P=%lld tests=%llu round=%d\n",pi,n[0],n[1],(unsigned long long)tests,round);for(int kind=0;kind<2;kind++)for(int k=0;k<4096;k++)for(auto&a:F.x[kind][k]){fprintf(f,"%c %d",kind?'P':'S',k);for(U x:a.t.x)fprintf(f," %u",x);fputc('\n',f);}fclose(f);}
int dump_node(Why const&w,unordered_map<Proof const*,int>&ids,ostream&f){if(!w)throw runtime_error("missing derivation");auto it=ids.find(w.get());if(it!=ids.end())return it->second;int a=w->a?dump_node(w->a,ids,f):-1,b=w->b?dump_node(w->b,ids,f):-1;int id=ids.size();ids.emplace(w.get(),id);f<<id<<" "<<w->op<<" "<<w->arg<<" "<<a<<" "<<b<<"\n";return id;}
void dump_failure(int kind,int key,R const&r){ofstream f("failure-"+to_string(pi)+".txt");f<<"FAIL "<<pi<<" "<<kind<<" "<<key;for(U x:r.t.x)f<<" "<<x;f<<"\n";unordered_map<Proof const*,int> ids;int root=dump_node(r.why,ids,f);f<<"ROOT "<<root<<"\n";}
struct Task{int mode,a,b;};

array<array<int,4096>,2> lroot,rroot;
bool relaythin(T const&m,bool right){for(U a:m.x)if(a&(right?0xcccc:0xff00))return false;return true;}
void buildrelays(){size_t n=0;for(int k=0;k<2;k++)for(int i=0;i<4096;i++)n+=F.x[k][i].size();nodes.reserve(nodes.size()+4*n);
 for(int kind=0;kind<2;kind++)for(int key=0;key<4096;key++){K a=tdec(key);vector<R> l,r;
  for(auto const&m:F.x[kind][key]){if(a.q==1&&relaythin(m.t,true))l.push_back(m);if(a.p==1&&relaythin(m.t,false))r.push_back(m);}
  lroot[kind][key]=build(l,0,l.size());rroot[kind][key]=build(r,0,r.size());}}
int relaykey(K A,K B){int c=A.c*(B.k&1);return tk({A.p,B.q,A.m,B.n,A.c^B.c,0,A.g&B.g,(A.k+B.k+2)%modk,A.a^B.a^c,A.b^B.b^c^(1-pi),A.f|B.f});}
array<T,2> getrelay(T const&A,T const&B,int todo){array<T,2> out;
 for(int l=0;l<2;l++)if(todo>>l&1)for(int u=0;u<4;u++)for(int z=0;z<2;z++){
   int a=(u-1-2*z-2*l+8)%4;
   if(pi?a>1:a==0)continue;
   for(int s=0;s<4;s++){U x=A.x[4*s+u];if(!x)continue;
    for(int t=0;t<4;t++){int y=(B.x[4*u+t]>>(4*z))&15;if(!y)continue;
     for(int i=0;i<4;i++)if(x>>(4*i+z)&1)out[l].x[4*s+t]|=y<<(4*i);}}
 }return out;}
void relayrec(Family&out,Stats&st,int ia,int ib,int key,int todo,bool all){
 const Node&A=nodes[ia],&B=nodes[ib];uint64_t pairs=all?uint64_t(A.n)*B.n:paircount(A,B);if(!pairs)return;++st.nodes;
 auto m=getrelay(A.lo,B.lo,todo);int fail=0;
 for(int l=0;l<2;l++)if(todo>>l&1){if(covered(out,0,key,m[l]))st.coverage+=pairs;else fail|=1<<l;}
 if(!fail)return;
 if(A.l<0&&B.l<0){++st.leaves;for(int l=0;l<2;l++)if(fail>>l&1){st.added+=put(out,0,key,m[l],true,makewhy('L',l,A.why,B.why));st.coverage+=pairs;}return;}
 if(splitA(A,B)){relayrec(out,st,A.l,ib,key,fail,all);relayrec(out,st,A.r,ib,key,fail,all);}
 else{relayrec(out,st,ia,B.l,key,fail,all);relayrec(out,st,ia,B.r,key,fail,all);}
}
void loadordinary(const char*path,bool fresh){
 ifstream in(path);string line;getline(in,line);int p0,round;long long ns,np;unsigned long long nt;
 if(sscanf(line.c_str(),"DONE pi=%d S=%lld P=%lld tests=%llu round=%d",&p0,&ns,&np,&nt,&round)!=5||p0!=pi)throw runtime_error("input certificate header");
 long long cnt[2]={};int row=0;while(getline(in,line)){istringstream ss(line);char c;int key;if(!(ss>>c>>key)||(c!='S'&&c!='P')||key<0||key>=4096)throw runtime_error("input row");T t;for(U &x:t.x){int v;if(!(ss>>v)||v<0||v>65535)throw runtime_error("input mask");x=v;}string extra;if(ss>>extra)throw runtime_error("input excess");int k=c=='P';++cnt[k];put(F,k,key,t,fresh,makewhy('C',row++));}
 if(cnt[0]!=ns||cnt[1]!=np)throw runtime_error("input count");
}
int taskleft(Task t){return t.mode>=4?lroot[t.mode-4][t.a]:roots[t.mode==1||t.mode==2?1:0][t.a];}
int taskright(Task t){return t.mode>=4?rroot[1][t.b]:roots[t.mode==0||t.mode==2?1:0][t.b];}

int main(int argc,char**argv){
 pi=argc>1?atoi(argv[1]):0;assert(pi==0||pi==1);modk=pi?4:2;
 int nthreads=argc>2?atoi(argv[2]):2,maxround=argc>3?atoi(argv[3]):100;assert(nthreads>0&&nthreads<=16&&maxround>0);
 init();initprod();if(argc>4)loadordinary(argv[4],argc<=5||atoi(argv[5])==0);seedSP();uint64_t total=0;
 for(int round=0;round<maxround;round++){
  long long n[2]={};for(int kind=0;kind<2;kind++)for(int k=0;k<4096;k++)n[kind]+=F.x[kind][k].size();
  cerr<<"round="<<round<<" S="<<n[0]<<" P="<<n[1]<<"\n";
  for(int kind=0;kind<2;kind++)for(int k=0;k<4096;k++)for(auto&a:F.x[kind][k])if(!finalP(a.t,tdec(k))){cerr<<"FAIL FINAL kind="<<kind<<" key="<<k<<"\n";dump_failure(kind,k,a);snapshot("fullsp-relay-"+to_string(pi)+".txt",round,total);return 1;}
  snapshot("fullsp-relay-"+to_string(pi)+".txt",round,total);
  buildall();buildrelays();
  vector<Task> tasks;
  for(int a=0;a<4096;a++)for(int b=0;b<4096;b++){
    K A=tdec(a),B=tdec(b);
    if(roots[0][a]>=0&&roots[1][b]>=0&&legalser(A,B)&&paircount(nodes[roots[0][a]],nodes[roots[1][b]]))tasks.push_back({0,a,b});
    if(roots[1][a]>=0&&roots[0][b]>=0&&legalpar(A,B)&&paircount(nodes[roots[1][a]],nodes[roots[0][b]]))tasks.push_back({1,a,b});
    if(roots[1][a]>=0&&roots[1][b]>=0&&legalser(A,B)&&paircount(nodes[roots[1][a]],nodes[roots[1][b]]))tasks.push_back({2,a,b});
    if(A.q==1&&B.p==1&&A.n+B.m<=1&&(A.g||B.g)&&rroot[1][b]>=0)for(int kind=0;kind<2;kind++)if(lroot[kind][a]>=0&&(round==0||paircount(nodes[lroot[kind][a]],nodes[rroot[1][b]])))tasks.push_back({4+kind,a,b});
    if(a<=b&&roots[0][a]>=0&&roots[0][b]>=0&&legalpar(A,B)&&paircount(nodes[roots[0][a]],nodes[roots[0][b]]))tasks.push_back({3,a,b});
  }
  sort(tasks.begin(),tasks.end(),[](Task a,Task b){auto cost=[](Task t){return uint64_t(nodes[taskleft(t)].n)*nodes[taskright(t)].n;};return cost(a)>cost(b);});
  vector<Family> out(nthreads);vector<Stats> stat(nthreads);atomic<size_t> next{0},done{0};vector<thread> ts;auto start=chrono::steady_clock::now();reverse_fresh(out[0]);
  for(int z=0;z<nthreads;z++)ts.emplace_back([&,z]{for(;;){size_t i=next++;if(i>=tasks.size())return;Task t=tasks[i];K A=tdec(t.a),B=tdec(t.b);if(t.mode>=4)relayrec(out[z],stat[z],taskleft(t),taskright(t),relaykey(A,B),3,round==0);else if(t.mode&1)parrec(out[z],stat[z],roots[t.mode==1?1:0][t.a],roots[0][t.b],A.p*B.p,A.q*B.q,keypar(A,B));else{array<int,3>ks;for(int l=0;l<3;l++)ks[l]=keyser(A,B,l);serrec(out[z],stat[z],roots[t.mode==0?0:1][t.a],roots[1][t.b],A.q*B.p,ks,7,0);}size_t d=++done;if(d%10000==0){auto sec=chrono::duration_cast<chrono::seconds>(chrono::steady_clock::now()-start).count();cerr<<"tasks "<<d<<"/"<<tasks.size()<<" elapsed="<<sec<<"\n";}}});
  for(auto&t:ts)t.join();Stats st;for(auto&s:stat){st.nodes+=s.nodes;st.leaves+=s.leaves;st.coverage+=s.coverage;st.added+=s.added;}total+=st.coverage;
  for(int kind=0;kind<2;kind++)for(int k=0;k<4096;k++)for(auto&a:F.x[kind][k])a.fresh=false;
  long long newcount=0;for(auto&f:out)for(int kind=0;kind<2;kind++)for(int k=0;k<4096;k++)for(auto&a:f.x[kind][k])newcount+=put(F,kind,k,a.t,true,a.why);
  cerr<<"round "<<round<<" complete nodes="<<st.nodes<<" leaves="<<st.leaves<<" coverage="<<st.coverage<<" accepted="<<newcount<<" total="<<total<<"\n";
  snapshot("fullsp-relay-"+to_string(pi)+".txt",round,total);if(!newcount){cerr<<"FIXED POINT\n";return 0;}
 }
 cerr<<"ROUND LIMIT (not a theorem)\n";return 3;
}
