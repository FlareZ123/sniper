#define main generate_main
#include "check_k5_canon_agent93.cpp"
#undef main
#include <map>
#include <numeric>
const V ALL=(1ull<<45)-1;
int ix[10][10],col[1024],piv[42];
using Row=array<int64_t,126>;
struct M{V mask; Row row;array<int8_t,42> c; V binary;};vector<M> ms;
int64_t largest=0;uint64_t used=0;
void init(){int k=0;for(int a=0;a<10;a++)for(int b=a+1;b<10;b++)ix[a][b]=ix[b][a]=k++;k=0;for(int s=0;s<512;s++)if(pc(s)==5)col[s]=k++;assert(k==126);
 vector<pair<int,int>> pairs;
 auto rec=[&](auto&&self,U left)->void{if(!left){M m{};for(auto [a,b]:pairs)m.mask|=1ull<<ix[a][b];for(int c=0;c<32;c++){int s=0;for(int j=0;j<5;j++)s|=1<<((c>>j&1)?pairs[j].second:pairs[j].first);if(s&512)continue;m.row[col[s]]=pc(c)&1?-1:1;}ms.push_back(m);return;}int a=low(left);left^=1u<<a;for(U s=left;s;s&=s-1){int b=low(s);pairs.push_back({a,b});self(self,left^(1u<<b));pairs.pop_back();}};rec(rec,1023);assert(ms.size()==945);
 array<Row,126> basis{};array<bool,126> have{};int rank=0;
 for(auto&m:ms){Row x=m.row;for(int i=0;i<126;i++)if(x[i]){if(!have[i]){if(x[i]<0)for(int j=i;j<126;j++)x[j]=-x[j];assert(x[i]==1);basis[i]=x;have[i]=true;rank++;break;}int64_t q=x[i];for(int j=i;j<126;j++){__int128 v=(__int128)x[j]-(__int128)q*basis[i][j];assert(v>-(1ll<<60)&&v<(1ll<<60));x[j]=v;}}}
 assert(rank==42);k=0;for(int i=0;i<126;i++)if(have[i])piv[k++]=i;for(auto&m:ms)for(int j=0;j<42;j++){m.c[j]=m.row[piv[j]];if(m.c[j])m.binary|=1ull<<j;}
}
int rank2(V complement){array<V,42> b{};int rank=0;for(auto&m:ms)if(!(m.mask&complement)){V x=m.binary;while(x){int i=__builtin_ctzll(x);if(b[i])x^=b[i];else{b[i]=x;rank++;break;}}if(rank==42)return rank;}return rank;}
pair<int,int> rankZ(V complement){array<array<int64_t,42>,42>b{};int r=0,units=0;for(auto&m:ms)if(!(m.mask&complement)){used++;array<int64_t,42>x{};for(int i=0;i<42;i++)x[i]=m.c[i];for(int i=0;i<42;i++)if(x[i]){if(!b[i][i]){if(x[i]<0)for(int j=i;j<42;j++)x[j]=-x[j];b[i]=x;r++;units+=x[i]==1;break;}auto&p=b[i];while(x[i]){int64_t q=x[i]/p[i];for(int j=i;j<42;j++){__int128 v=(__int128)x[j]-(__int128)q*p[j];if(v<=-((__int128)1<<60)||v>=((__int128)1<<60)){cerr<<"overflow\n";exit(4);}x[j]=v;largest=max(largest,(int64_t)llabs(x[j]));}if(x[i]){units-=p[i]==1;if(x[i]<0)for(int j=i;j<42;j++)x[j]=-x[j];swap(x,p);units+=p[i]==1;}}}if(r==42&&units==42)break;}return {r,units};}
bool conn5(const Adj&a){array<int,1024> count{};for(int i=0;i<10;i++){U s=a[i];assert(pc(s)<=4);if(pc(s)==4&&++count[s]==2)return false;for(U t=s;t;t=(t-1)&s)if(pc(t)==3&&++count[t]==3)return false;}return true;}
int cutcomp(const Adj&a){int best=0;for(U s=1;s<1024;s+=2)if(pc(s)==5){U left=1023;int c=0;while(left){U f=left&-left;left^=f;c++;while(f){int v=low(f);f&=f-1;U p=left&~a[v]&((s>>v&1)?(1023^s):s);left^=p;f|=p;}}best=max(best,c);if(best==5)return best;}return best;}
int rook(V x){Adj a{};for(int i=0;i<9;i++)for(int j=i+1;j<9;j++)if(i/3!=j/3&&i%3!=j%3){a[i]|=1u<<j;a[j]|=1u<<i;}return canon(a,10)==x;}
int main(int argc,char**argv){init();ifstream f("maxdeg4_n10.bin",ios::binary);if(!f){cerr<<"generate first\n";return 1;}vector<V> all;for(V x;f.read((char*)&x,8);)all.push_back(x);sort(all.begin(),all.end(),[](V a,V b){int x=__builtin_popcountll(a),y=__builtin_popcountll(b);return x!=y?x>y:a<b;});unordered_set<V> full;map<int,long long> hist,obsHist;long long eligible=0,calc=0,fullCalc=0,skip=0,unknown=0,nonunit=0,unexpectedPositive=0;ofstream bad("order10_bad.txt");for(V x:all){Adj a=decode(x,10);if(!conn5(a))continue;eligible++;bool positive=full.count(x);if(positive)skip++;else{calc++;auto [r,u]=rankZ(x);if(u!=r){nonunit++;cerr<<"NONUNIT "<<x<<" "<<r<<" "<<u<<" GF2="<<rank2(x)<<endl;}hist[r]++;if(r==42&&u==42){positive=true;fullCalc++;}else{int c=cutcomp(a),rk=rook(x);obsHist[c]++;bad<<x<<" rank="<<r<<" units="<<u<<" cut="<<c<<" rook="<<rk<<" edges="<<45-__builtin_popcountll(x)<<endl;if(c<3&&!rk){unknown++;cerr<<"UNEXPLAINED "<<x<<" rank="<<r<<" cut="<<c<<endl;}}}
 if(positive){if(cutcomp(a)>=3||rook(x))unexpectedPositive++;for(int i=0;i<10;i++)for(U s=a[i]&~((1u<<(i+1))-1);s;s&=s-1){int j=low(s);Adj b=a;b[i]^=1u<<j;b[j]^=1u<<i;full.insert(canon(b,10));}}}
 cout<<"eligible="<<eligible<<" direct="<<calc<<" directFull="<<fullCalc<<" monotone="<<skip<<" unknown="<<unknown<<" nonunit="<<nonunit<<" unexpectedPositive="<<unexpectedPositive<<" rows="<<used<<" largest="<<largest<<endl;for(auto[r,c]:hist)cout<<"rank "<<r<<" direct "<<c<<endl;for(auto[r,c]:obsHist)cout<<"bad cutcomp "<<r<<" count "<<c<<endl;assert(all.size()==108376&&eligible==102630&&calc==492&&fullCalc==406&&skip==102138&&unknown==0&&nonunit==0&&unexpectedPositive==0&&used==35721&&largest==3);return 0;}
