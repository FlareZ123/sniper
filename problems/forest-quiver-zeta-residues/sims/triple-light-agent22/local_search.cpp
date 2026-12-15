#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <fstream>
#include <vector>
#include <sys/mman.h>
#include <sys/stat.h>
#include <fcntl.h>
#include <unistd.h>
using namespace std;using U=uint64_t;using K=array<U,3>;
K mod,neg,logt[2420],g[180][4][2];U pw[21];
inline K add(K a,const K& b){for(int i=0;i<3;i++){a[i]+=b[i];if(a[i]>=mod[i])a[i]-=mod[i];}return a;}
inline K sub(K a,const K& b){for(int i=0;i<3;i++){a[i]+=mod[i]-b[i];if(a[i]>=mod[i])a[i]-=mod[i];}return a;}
inline U mix(U x){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);}
inline U hashkey(const K&a){return mix(a[0]+0x9e3779b97f4a7c15ULL)^mix(a[1]+0x846ca68bULL)^mix(a[2]+0x71e429b3ULL);}
bool allowed(int j,int s){return j==0?s==0:j==3?s==1:true;}
U countlists(int n,int a,int b){U z[4]={};z[a]=1;while(n--){U sum=0;for(int j=a;j<=b;j++){sum+=z[j];z[j]+=(j==0||j==3?1:2)*sum;}}U total=0;for(int j=a;j<=b;j++)total+=z[j];return total;}
template<class F> void enumerate(int start,int end,int first,int jmin,int jmax,K k,U code,F& visit){visit(k,code);for(int c=start;c<=end;c++)for(int j=jmin;j<=jmax;j++)for(int s=0;s<2;s++)if(allowed(j,s))enumerate(c+1,end,first,j,jmax,add(k,g[c][j][s]),code+pw[c-first]*(1+2*j+s),visit);}
K decode(U code,int first,int last,int lo,int hi){K ans{};int prev=lo;for(int c=first;c<=last;c++){int v=code%9;code/=9;if(v){int j=(v-1)/2,s=(v-1)%2;assert(j>=prev&&j<=hi&&allowed(j,s));prev=j;ans=add(ans,g[c][j][s]);}}assert(code==0);return ans;}
struct Record{U h,code;};struct Shard{int j;K k;U code;};
int main(int argc,char**argv){assert(argc>=5);int d=atoi(argv[1]),m=atoi(argv[2]),q=atoi(argv[3]),N=3*d-1;string mode=argv[4];assert(d==11);for(U&v:mod)cin>>v;for(U&v:neg)cin>>v;for(int t=0;t<2420;t++){long long x,y,z;cin>>x>>y>>z;if(t==0||t==1210){assert(x==-1&&y==-1&&z==-1);continue;}assert(x>=0&&y>=0&&z>=0&&(U)x<mod[0]&&(U)y<mod[1]&&(U)z<mod[2]);logt[t]={(U)x,(U)y,(U)z};}assert(cin);assert(add(neg,neg)==K{}&&neg!=K{});pw[0]=1;for(int i=1;i<=20;i++)pw[i]=9*pw[i-1];for(int c=1;c<=N;c++)for(int j=0;j<=3;j++)for(int s=0;s<2;s++)if(allowed(j,s)){int t=(1089*(1-s)+(847+d)*j-c)%2420;if(t<0)t+=2420;assert(t!=0&&t!=1210);g[c][j][s]=s?add(logt[t],neg):logt[t];}for(int c=1;c<=N;c++)for(int j=0;j<=3;j++)for(int s=0;s<2;s++)if(allowed(j,s))assert(add(g[c][j][s],g[3*d-c][3-j][1-s])==K{});
 U nl=countlists(m,0,q),nr=countlists(N-m,q,3);U bits=1<<20;while(bits<16*nl)bits*=2;string path="/tmp/a22/table-"+to_string(m)+"-"+to_string(q);U blen=bits/8,tlen=nl*sizeof(Record);
 vector<Shard> shards={{q,K{},0}};for(int c=m+1;c<=m+2;c++){vector<Shard> next;for(auto a:shards){next.push_back(a);for(int j=a.j;j<=3;j++)for(int s=0;s<2;s++)if(allowed(j,s))next.push_back({j,add(a.k,g[c][j][s]),a.code+pw[c-m-1]*(1+2*j+s)});}shards=move(next);}U total=0;for(auto a:shards)total+=countlists(N-m-2,a.j,3);assert(total==nr);
 if(mode=="list"){for(int i=0;i<(int)shards.size();i++)cout<<i<<" "<<countlists(N-m-2,shards[i].j,3)<<"\n";return 0;}
 if(mode=="store"){
 vector<U>bloom(bits/64,0);vector<Record>table;table.reserve(nl);auto setbit=[&](U x){x&=bits-1;bloom[x>>6]|=1ULL<<(x&63);};auto store=[&](const K&k,U code){U h=hashkey(k);table.push_back({h,code});setbit(h);setbit(mix(h+0x9e3779b97f4a7c15ULL));};enumerate(1,m,1,0,q,K{},0,store);assert(table.size()==nl);sort(table.begin(),table.end(),[](Record a,Record b){return a.h<b.h;});ofstream f(path,ios::binary);f.write((char*)bloom.data(),blen);f.write((char*)table.data(),tlen);assert(f);cout<<"stored "<<nl<<" right "<<nr<<" shards "<<shards.size()<<endl;return 0;}
 assert(mode=="query"&&argc>=6);int fd=open(path.c_str(),O_RDONLY);assert(fd>=0);struct stat st{};assert(fstat(fd,&st)==0&&(U)st.st_size==blen+tlen);void*buf=mmap(NULL,blen+tlen,PROT_READ,MAP_SHARED,fd,0);assert(buf!=MAP_FAILED);auto bloom=(const U*)buf;auto table=(const Record*)((const char*)buf+blen);auto hasbit=[&](U x){x&=bits-1;return (bloom[x>>6]>>(x&63))&1ULL;};
 for(int k=5;k<argc;k++){int i=atoi(argv[k]);assert(i>=0&&i<(int)shards.size());auto a=shards[i];U visits=0,hashhits=0,exact=0;auto query=[&](const K&k,U code){++visits;K target=sub(neg,k);U h=hashkey(target);if(!hasbit(h)||!hasbit(mix(h+0x9e3779b97f4a7c15ULL)))return;auto it=lower_bound(table,table+nl,h,[](Record a,U b){return a.h<b;});for(;it!=table+nl&&it->h==h;++it){++hashhits;if(decode(it->code,1,m,0,q)==target){++exact;cerr<<"EXACT candidate "<<it->code<<" "<<code<<endl;}}};enumerate(m+3,N,m+1,a.j,3,a.k,a.code,query);assert(visits==countlists(N-m-2,a.j,3));cout<<m<<" "<<q<<" "<<i<<" "<<visits<<" "<<hashhits<<" "<<exact<<endl;if(exact)return 1;}
 munmap(buf,blen+tlen);close(fd);
}
