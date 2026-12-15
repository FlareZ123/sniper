// Independent certificate checker for the W/P/H serial-hub grammar.
#include <array>
#include <vector>
#include <cstdint>
#include <iostream>
#include <fstream>
#include <sstream>
#include <stdexcept>
#include <algorithm>
#include <atomic>
#include <thread>
#include <numeric>
#include <immintrin.h>
using namespace std;
using U=uint16_t;using Mask=array<U,16>;
struct K{int p,q,m,n,c,d,g,k,a,b,f;};
int pi=0,modk=2;
K decode(int z){return {z&1,z>>1&1,z>>2&1,z>>3&1,z>>4&1,z>>5&1,z>>6&1,z>>7&3,z>>9&1,z>>10&1,z>>11&1};}
int encode(K k){return k.p+2*k.q+4*k.m+8*k.n+16*k.c+32*k.d+64*k.g+128*k.k+512*(k.f?0:k.a)+1024*k.b+2048*k.f;}
int mod4(int x){return (x%4+4)%4;}
int halfsum(int p,int q,int x,int y){int h=p+q+2*x+2*y;return mod4((h-(h%2))/2);}
bool loop(int l,int q){q=mod4(q);return l==0?q==0:l==1?q==2:q%2==1;}
bool subset(Mask const&a,Mask const&b){auto x=_mm256_loadu_si256((const __m256i*)a.data()),y=_mm256_loadu_si256((const __m256i*)b.data());return _mm256_testc_si256(y,x);}
void put(Mask&m,int s,int t,int x,int y){m[4*s+t]|=1u<<(4*x+y);}
int pop(Mask const&m){int n=0;for(U x:m)n+=__builtin_popcount(x);return n;}
array<array<vector<Mask>,4096>,3> fam;
struct Node{Mask lower{},sample{};int left=-1,right=-1,count=0,pop=0;};vector<Node> tree;array<array<int,4096>,3> root;
int build(vector<Mask>&v,size_t lo,size_t hi){if(lo==hi)return -1;Node nd;nd.lower.fill(65535);nd.sample=v[lo];nd.count=hi-lo;Mask upper{};for(size_t i=lo;i<hi;i++)for(int j=0;j<16;j++){nd.lower[j]&=v[i][j];upper[j]|=v[i][j];}nd.pop=pop(nd.lower);int id=tree.size();tree.push_back(nd);if(hi-lo==1)return id;
 int chosen=-1;size_t best=0;for(int j=0;j<16;j++){U diff=nd.lower[j]^upper[j];while(diff){int b=__builtin_ctz(diff);diff&=diff-1;size_t n=0;for(size_t i=lo;i<hi;i++)n+=(v[i][j]>>b)&1;size_t bal=min(n,hi-lo-n);if(bal>best){best=bal;chosen=16*j+b;}}}if(chosen<0)throw runtime_error("duplicate mask");auto mid=partition(v.begin()+lo,v.begin()+hi,[&](Mask const&m){return (m[chosen/16]>>(chosen%16)&1)==0;})-v.begin();if(mid<=lo||mid>=hi)throw runtime_error("tree partition");int l=build(v,lo,mid),r=build(v,mid,hi);tree[id].left=l;tree[id].right=r;return id;}
bool witness(int id,Mask const&m){if(id<0)return false;auto const&n=tree[id];if(!subset(n.lower,m))return false;if(subset(n.sample,m))return true;if(n.left<0)return false;return witness(n.left,m)||witness(n.right,m);}
bool cover(int kind,K k,Mask const&m){return witness(root[kind][encode(k)],m);}
void require(bool b,const char*what){if(!b)throw runtime_error(what);}
void seed(){for(int g=0;g<=1;g++)for(int m=0;m<=1;m++)if(g||m)for(int c=0;c<=1;c++)if(!g||c)for(int s=0;s<=m;s++){int p=(g+m)%2;Mask z{};for(int a=1;a<=(g?3:1);a+=2)for(int b=1;b<=(m?3:1);b+=2){int u=(g?a:0)+(m?b:0),v=(g?a:0)+(m?(s?4-b:b):0);for(int x=0;x<4;x++)for(int y=0;y<4;y++)if(!g||x!=y)put(z,x,y,(u-p)/2,(v-p)/2);}require(cover(0,{p,p,m,m,c,g,g,0,s,(g+m+s)%2,0},z),"seed");}}
uint64_t unary=0,finals=0;
void reverse_and_promote(){for(int kind=0;kind<=1;kind++)for(int key=0;key<4096;key++)for(auto const&m:fam[kind][key]){K a=decode(key);Mask z{};for(int s=0;s<4;s++)for(int t=0;t<4;t++)for(int x=0;x<4;x++)for(int y=0;y<4;y++)if(m[4*s+t]>>(4*x+y)&1)put(z,t,s,y,x);K b=a;b.a=(a.a+a.c*a.k)%2;b.b=(a.b+a.c*a.k)%2;swap(b.p,b.q);swap(b.m,b.n);require(cover(kind,b,z),"reversal");++unary;if(kind==0){require(cover(1,a,m),"promotion P");require(cover(2,a,m),"promotion H");unary+=2;}}}
void final(){for(int key=0;key<4096;key++){K a=decode(key);if(!a.g||a.p!=pi||a.q!=pi||a.k%2)continue;for(auto const&m:fam[1][key])for(int l=0;l<3;l++)for(int r=0;r<3;r++){if((a.b+a.c+(l==2)+(r==2)+pi*((a.k+2)/2))%2!=1)continue;if(!(a.f||l==2||r==2)&&(a.a+a.c+(l==1)+(r==1))%2)continue;++finals;bool ok=false;for(int s=0;s<4;s++)for(int t=0;t<4;t++)for(int x=0;x<4;x++)for(int y=0;y<4;y++)if((m[4*s+t]>>(4*x+y)&1)&&loop(l,s-x)&&loop(r,t-y))ok=true;require(ok,"final closure");}}}
// Independent row algebra: direct mod-four sumset of the middle-coordinate sets.
uint8_t sums[16][16];U trans[65536],addrow[16][65536];
void init(){for(int a=0;a<16;a++)for(int b=0;b<16;b++)for(int x=0;x<4;x++)if(a>>x&1)for(int y=0;y<4;y++)if(b>>y&1)sums[a][b]|=1u<<mod4(x+y);for(int n=1;n<65536;n++){int bit=__builtin_ctz((unsigned)n);trans[n]=trans[n^(1<<bit)]|(1u<<(4*(bit%4)+bit/4));}for(int a=0;a<16;a++)for(int n=1;n<65536;n++){int bit=__builtin_ctz((unsigned)n);int x=mod4(a/4+bit/4),y=mod4(a%4+bit%4);addrow[a][n]=addrow[a][n^(1<<bit)]|(1u<<(4*x+y));}}
struct Cache{uint32_t key=0;bool valid=false;array<U,4> val{};};
thread_local vector<Cache> cache(1<<18);
array<U,4> rowS(U a,U b){uint32_t k=(uint32_t(a)<<16)|b;uint32_t h=(k^(k>>16))*0x9e3779b1u;auto&e=cache[(h^(h>>15))&((1<<18)-1)];if(e.valid&&e.key==k)return e.val;array<U,4> out{};U B=trans[b];for(int x=0;x<4;x++)for(int y=0;y<4;y++){int z=sums[(a>>(4*x))&15][(B>>(4*y))&15];for(int c=0;c<4;c++)if(z>>c&1)out[c]|=1u<<(4*x+y);}e={k,true,out};return out;}
array<Mask,3> series(Mask const&A,Mask const&B,int p,int q,int todo){array<Mask,3> out{};int carry=halfsum(p,q,0,0);for(int s=0;s<4;s++)for(int t=0;t<4;t++){int l=0,n=0,f=0;for(int u=0;u<4;u++){U a=A[4*s+u],b=B[4*u+t];if(!a||!b)continue;auto m=rowS(a,b);int h=mod4(u-carry);if(todo&1)l|=m[h];if(todo&2)n|=m[mod4(h-2)];if(todo&4)f|=m[mod4(h-1)]|m[mod4(h-3)];if((!(todo&1)||l==65535)&&(!(todo&2)||n==65535)&&(!(todo&4)||f==65535))break;}out[0][4*s+t]=l;out[1][4*s+t]=n;out[2][4*s+t]=f;}return out;}
Mask parallel(Mask const&A,Mask const&B,K a,K b){Mask z{};int x=halfsum(a.p,b.p,0,0),y=halfsum(a.q,b.q,0,0);for(int i=0;i<16;i++){U u=A[i],v=B[i];if(!u||!v)continue;if(__builtin_popcount(u)+__builtin_popcount(v)>16){z[i]=65535;continue;}if(__builtin_popcount(u)>__builtin_popcount(v))swap(u,v);while(u){int bit=__builtin_ctz(u);u&=u-1;int s=mod4(bit/4+x),t=mod4(bit%4+y);z[i]|=addrow[4*s+t][v];if(z[i]==65535)break;}}return z;}
K serieskey(K a,K b,int l){return {a.p,b.q,a.m,b.n,(a.c+b.c)%2,0,a.g&&b.g,(a.k+b.k+1)%modk,(a.a+b.a+a.c*(b.k+1)+(l==1))%2,(a.b+b.b+a.c*(b.k+1)+(l==2))%2,a.f||b.f||l==2};}
K parallelkey(K a,K b){return {(a.p+b.p)%2,(a.q+b.q)%2,a.m+b.m,a.n+b.n,a.c,a.d+b.d,a.g||b.g,(a.k+b.k)%modk,(a.a+b.a)%2,(a.b+b.b)%2,a.f||b.f};}
bool serieslegal(K a,K b){return (a.q+b.p)%2==pi&&a.n+b.m<=1&&(a.g||b.g);}
bool parallellegal(K a,K b){return a.c==b.c&&a.d+b.d<=1&&a.m+b.m<=1&&a.n+b.n<=1;}
struct Stats{uint64_t blocks=0,pairs=0;};
int gain(Node const&n){if(n.left<0)return -1;return tree[n.left].pop+tree[n.right].pop-2*n.pop;}
bool choose(Node const&a,Node const&b){return b.left<0||(a.left>=0&&(gain(a)>gain(b)||(gain(a)==gain(b)&&a.count>=b.count)));}
void scheck(int ia,int ib,K a,K b,int dest,int todo,Stats&st){auto const&A=tree[ia],&B=tree[ib];++st.blocks;auto z=series(A.lower,B.lower,a.q,b.p,todo);int rem=0;for(int l=0;l<3;l++)if(todo>>l&1){if(cover(dest,serieskey(a,b,l),z[l]))st.pairs+=uint64_t(A.count)*B.count;else rem|=1<<l;}if(!rem)return;if(A.left<0&&B.left<0)throw runtime_error("uncovered series key="+to_string(encode(a))+","+to_string(encode(b))+" dest="+to_string(dest)+" loops="+to_string(rem));if(choose(A,B)){scheck(A.left,ib,a,b,dest,rem,st);scheck(A.right,ib,a,b,dest,rem,st);}else{scheck(ia,B.left,a,b,dest,rem,st);scheck(ia,B.right,a,b,dest,rem,st);}}
void pcheck(int ia,int ib,K a,K b,Stats&st){auto const&A=tree[ia],&B=tree[ib];++st.blocks;auto z=parallel(A.lower,B.lower,a,b);if(cover(1,parallelkey(a,b),z)){st.pairs+=uint64_t(A.count)*B.count;return;}if(A.left<0&&B.left<0)throw runtime_error("uncovered parallel key="+to_string(encode(a))+","+to_string(encode(b)));if(choose(A,B)){pcheck(A.left,ib,a,b,st);pcheck(A.right,ib,a,b,st);}else{pcheck(ia,B.left,a,b,st);pcheck(ia,B.right,a,b,st);}}
struct Task{int mode,a,b;uint64_t pairs;};
int main(int argc,char**argv){if(argc<3)throw runtime_error("usage: verify pi cert [threads]");pi=stoi(argv[1]);require(pi==0||pi==1,"parity");modk=pi?4:2;int threads=argc>3?stoi(argv[3]):4;require(threads>=1&&threads<=16,"threads");ifstream f(argv[2]);string line;getline(f,line);int p0,round;long long w0,p1,h0;unsigned long long nt;require(sscanf(line.c_str(),"DONE pi=%d W=%lld P=%lld H=%lld tests=%llu round=%d",&p0,&w0,&p1,&h0,&nt,&round)==6&&p0==pi,"header");array<long long,3> counts{};
 while(getline(f,line)){istringstream in(line);char c;int key;require(bool(in>>c>>key)&&(c=='W'||c=='P'||c=='H')&&key>=0&&key<4096,"row key");K k=decode(key);require(encode(k)==key&&k.k<modk&&(!k.d||(k.c&&k.g))&&(k.p+k.q+pi*k.k)%2==0,"metadata");int kind=c=='W'?0:c=='P'?1:2;Mask m{};for(U&v:m){int x;require(bool(in>>x)&&x>=0&&x<=65535,"row mask");v=x;}string extra;require(!(in>>extra),"extra fields");if(kind!=1){require(k.p||k.m,"left nonempty wire");if(kind==0)require(k.q||k.n,"right nonempty wire");for(U x:m)for(int bit=0;bit<16;bit++)if(x>>bit&1){require(k.p?bit/4<=1:bit/4!=0,"left wire contribution");if(kind==0)require(k.q?bit%4<=1:bit%4!=0,"right wire contribution");}}fam[kind][key].push_back(m);++counts[kind];}
 require(counts[0]==w0&&counts[1]==p1&&counts[2]==h0&&w0>0&&p1>0&&h0>0,"record count");tree.reserve(2*(w0+p1+h0));for(int kind=0;kind<3;kind++)for(int k=0;k<4096;k++)root[kind][k]=build(fam[kind][k],0,fam[kind][k].size());init();seed();reverse_and_promote();final();cerr<<"unary="<<unary<<" finals="<<finals<<" tree="<<tree.size()<<"\n";
 vector<Task> tasks;uint64_t expected=0;for(int a=0;a<4096;a++)for(int b=0;b<4096;b++){K A=decode(a),B=decode(b);for(int mode=0;mode<3;mode++){int ka=mode==2?1:2,kb=mode==0?1:0;int ia=root[ka][a],ib=root[kb][b];if(ia<0||ib<0||!(mode==2?parallellegal(A,B):serieslegal(A,B)))continue;uint64_t n=uint64_t(tree[ia].count)*tree[ib].count*(mode==2?1:3);expected+=n;tasks.push_back({mode,a,b,n});}}
 sort(tasks.begin(),tasks.end(),[](auto a,auto b){return a.pairs>b.pairs;});atomic<size_t> next{0},done{0};vector<Stats> stats(threads);vector<thread> ts;atomic<bool> fail{false};for(int z=0;z<threads;z++)ts.emplace_back([&,z]{try{while(!fail){size_t i=next++;if(i>=tasks.size())return;auto t=tasks[i];K a=decode(t.a),b=decode(t.b);if(t.mode==2)pcheck(root[1][t.a],root[0][t.b],a,b,stats[z]);else scheck(root[2][t.a],root[t.mode==0?1:0][t.b],a,b,t.mode==0?2:0,7,stats[z]);size_t d=++done;if(d%20000==0)cerr<<"verified tasks "<<d<<"/"<<tasks.size()<<"\n";}}catch(exception const&e){fail=true;cerr<<"FAIL "<<e.what()<<"\n";}});for(auto&t:ts)t.join();require(!fail,"binary closure");uint64_t pairs=0,blocks=0;for(auto&s:stats){pairs+=s.pairs;blocks+=s.blocks;}require(pairs==expected,"pair accounting");cout<<"VERIFIED pi="<<pi<<" W="<<w0<<" P="<<p1<<" H="<<h0<<" binary="<<pairs<<" blocks="<<blocks<<" unary="<<unary<<" finals="<<finals<<"\n";
}
