#include <bits/stdc++.h>
#include <sys/mman.h>
#include <sys/stat.h>
#include <fcntl.h>
#include <unistd.h>
using namespace std; using U=uint64_t;using L=int64_t;using V=uint32_t;using W=uint16_t;
struct K{U a,b;bool operator==(const K&o)const{return a==o.a&&b==o.b;}};U ma,mb;
K add(K x,K y){U a=x.a+y.a,b=x.b+y.b;return {a>=ma?a-ma:a,b>=mb?b-mb:b};}
K sub(K x,K y){return {x.a>=y.a?x.a-y.a:ma-y.a+x.a,x.b>=y.b?x.b-y.b:mb-y.b+x.b};}
U hashkey(K k){U h=k.a*0x9e3779b97f4a7c15ull+k.b;h^=h>>30;h*=0xbf58476d1ce4e5b9ull;h^=h>>27;h*=0x94d049bb133111ebull;return h^(h>>31);}
struct Row{L slack;int cost;K k;int id;};
struct H{K k;L slack;V prev;W cost,last;};static_assert(sizeof(H)==32);
int last(const H&h){return h.last==65535?-1:h.last;}
struct Header{U n,slots,unique;};
template<class T> void writeall(FILE*f,const T*a,U n){assert(fwrite(a,sizeof(T),n,f)==n);}
int main(int argc,char**argv){ios::sync_with_stdio(false);cin.tie(nullptr);assert(argc>=3);string cmd=argv[1],path=argv[2];int B,n;L R;K z;assert(cin>>B>>R>>n>>ma>>mb>>z.a>>z.b);assert(B>0&&B<65535&&n<65535&&R>0&&ma>1&&mb>1&&ma<(1ull<<62)&&mb<(1ull<<62)&&z.a<ma&&z.b<mb);vector<Row>a(n);for(auto&r:a){assert(cin>>r.slack>>r.cost>>r.k.a>>r.k.b>>r.id);assert(r.slack>0&&r.slack<=R&&r.cost>0&&r.k.a<ma&&r.k.b<mb);}for(int i=1;i<n;i++)assert(a[i-1].slack<=a[i].slack);L half=R/2; int mincost=INT_MAX,maxcost=0;for(auto&r:a){mincost=min(mincost,r.cost);maxcost=max(maxcost,r.cost);}int cap=(B-mincost+maxcost)/2;
if(cmd=="build"||cmd=="count"){
 vector<H> hs;if(argc>3)hs.reserve(stoull(argv[3]));hs.push_back({{0,0},0,0,0,65535});
 auto dfs=[&](auto&&self,int i,L sl,int cost,K k,V prev)->void{for(int j=i;j<n&&a[j].slack<=half-sl;j++){if(a[j].cost>cap-cost)continue;assert(hs.size()<UINT32_MAX-1);V p=hs.size();K q=add(k,a[j].k);hs.push_back({q,sl+a[j].slack,prev,W(cost+a[j].cost),W(j)});self(self,j,sl+a[j].slack,cost+a[j].cost,q,p);}};dfs(dfs,0,0,0,{0,0},0);cerr<<"halves "<<hs.size()<<" halfcost "<<cap<<"\n";if(cmd=="count")return 0;
 U slots=1;while(slots<hs.size()*1.5)slots*=2;vector<V> tab(slots,0),next(hs.size(),0);U unique=0;
 for(V i=0;i<hs.size();i++){U s=hashkey(hs[i].k)&(slots-1);while(tab[s]&&!(hs[tab[s]-1].k==hs[i].k))s=(s+1)&(slots-1);if(!tab[s])unique++;next[i]=tab[s];tab[s]=i+1;}cerr<<"distinct "<<unique<<" slots "<<slots<<"\n";
 FILE*f=fopen(path.c_str(),"wb");assert(f);Header h{hs.size(),slots,unique};writeall(f,&h,1);writeall(f,hs.data(),h.n);writeall(f,tab.data(),slots);writeall(f,next.data(),h.n);assert(!fclose(f));return 0;
}
assert((cmd=="query"&&argc==5)||(cmd=="bloom"&&argc==3));int lo=0,hi=n;if(cmd=="query"){lo=stoi(argv[3]);hi=stoi(argv[4]);assert(0<=lo&&lo<=hi&&hi<=n);}int fd=open(path.c_str(),O_RDONLY);assert(fd>=0);struct stat st{};assert(!fstat(fd,&st));void*p=mmap(nullptr,st.st_size,PROT_READ,MAP_PRIVATE,fd,0);assert(p!=MAP_FAILED);auto h=*static_cast<Header*>(p);assert(st.st_size==sizeof(Header)+h.n*(sizeof(H)+sizeof(V))+h.slots*sizeof(V));const H*hs=(const H*)((const char*)p+sizeof(Header));const V*tab=(const V*)(hs+h.n);const V*next=tab+h.slots;U mask=h.slots-1;
const U bits=1ull<<29,bmask=bits-1;string bfpath=path+".bf";
if(cmd=="bloom"){vector<U> bf(bits/64);for(U i=0;i<h.n;i++){U k=hashkey(hs[i].k);U a=k&bmask,b=(k>>32)&bmask;bf[a>>6]|=1ull<<(a&63);bf[b>>6]|=1ull<<(b&63);}FILE*f=fopen(bfpath.c_str(),"wb");assert(f);writeall(f,bf.data(),bf.size());assert(!fclose(f));return 0;}
int bfd=open(bfpath.c_str(),O_RDONLY);assert(bfd>=0);struct stat bst{};assert(!fstat(bfd,&bst)&&bst.st_size==bits/8);const U*bf=(const U*)mmap(nullptr,bits/8,PROT_READ,MAP_PRIVATE,bfd,0);assert(bf!=MAP_FAILED);
U tests=0,hits=0,passed=0;vector<int> stack;auto emit=[&](int j,V k){cout<<"candidate";if(j>=0)cout<<" "<<a[j].id;for(int t:stack)cout<<" "<<a[t].id;while(k>0){cout<<" "<<a[hs[k].last].id;k=hs[k].prev;}cout<<"\n";hits++;};if(lo==0&&z.a==0&&z.b==0)emit(-1,0);
for(int j=lo;j<hi;j++){auto&r=a[j];L bound=min(half,(R-r.slack)/2);if(bound<0||r.cost>B)continue;K target=sub(z,r.k);
 auto dfs=[&](auto&&self,int i,L sl,int cost,K k)->void{K need=sub(target,k);tests++;U hash=hashkey(need),l=hash&bmask,m=(hash>>32)&bmask;if((bf[l>>6]>>(l&63)&1)&&(bf[m>>6]>>(m&63)&1)){passed++;U s=hash&mask;while(tab[s]&&!(hs[tab[s]-1].k==need))s=(s+1)&mask;for(V t=tab[s];t;t=next[t-1]){V k=t-1;const H&b=hs[k];if(last(b)>j||b.cost>(B-r.cost+maxcost)/2||b.slack<sl||b.slack+sl+r.slack>R||b.cost+cost+r.cost>B)continue;emit(j,k);}}
 for(int l=i;l<=j&&a[l].slack<=bound-sl;l++){if(a[l].cost>min(cap,(B-r.cost+maxcost)/2)-cost)continue;stack.push_back(l);self(self,l,sl+a[l].slack,cost+a[l].cost,add(k,a[l].k));stack.pop_back();}};dfs(dfs,0,0,0,{0,0});}
cerr<<"range "<<lo<<" "<<hi<<" tests "<<tests<<" bloom "<<passed<<" hits "<<hits<<"\n";assert(!munmap(p,st.st_size));assert(!munmap((void*)bf,bits/8));close(bfd);close(fd);
}
