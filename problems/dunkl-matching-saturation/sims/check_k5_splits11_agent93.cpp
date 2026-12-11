#define main generate_main
#include "check_k5_canon_agent93.cpp"
#undef main
#include <map>
#include <string>
using A11=Adj;
int ix11[11][11],col11[2048],piv11[132];
using R11=array<int64_t,252>;
struct M11{V mask;R11 row;array<int8_t,132>c;};vector<M11>ms11;
uint64_t used11=0;int64_t largest11=0;
void init11(){int k=0;for(int a=0;a<11;a++)for(int b=a+1;b<11;b++)ix11[a][b]=ix11[b][a]=k++;k=0;for(int s=0;s<1024;s++)if(pc(s)==5)col11[s]=k++;assert(k==252);vector<pair<int,int>>pairs;
 auto rec=[&](auto&&self,U left)->void{if(!left){M11 m{};for(auto [a,b]:pairs)m.mask|=1ull<<ix11[a][b];for(int c=0;c<32;c++){int s=0;for(int j=0;j<5;j++)s|=1<<((c>>j&1)?pairs[j].second:pairs[j].first);if(s&1024)continue;m.row[col11[s]]=pc(c)&1?-1:1;}ms11.push_back(m);return;}int a=low(left);left^=1u<<a;for(U s=left;s;s&=s-1){int b=low(s);pairs.push_back({a,b});self(self,left^(1u<<b));pairs.pop_back();}};for(int q=0;q<11;q++)rec(rec,2047^(1u<<q));assert(ms11.size()==10395);
 array<R11,252>basis{};array<bool,252>have{};int rank=0;for(auto&m:ms11){R11 x=m.row;for(int i=0;i<252;i++)if(x[i]){if(!have[i]){if(x[i]<0)for(int j=i;j<252;j++)x[j]=-x[j];assert(x[i]==1);basis[i]=x;have[i]=true;rank++;break;}int64_t q=x[i];for(int j=i;j<252;j++){__int128 v=(__int128)x[j]-(__int128)q*basis[i][j];assert(v>-(1ll<<60)&&v<(1ll<<60));x[j]=v;}}}assert(rank==132);k=0;for(int i=0;i<252;i++)if(have[i])piv11[k++]=i;for(auto&m:ms11)for(int j=0;j<132;j++)m.c[j]=m.row[piv11[j]];
}
pair<int,int> rankZ11(V complement){array<array<int64_t,132>,132>b{};int r=0,units=0;for(auto&m:ms11)if(!(m.mask&complement)){used11++;array<int64_t,132>x{};for(int i=0;i<132;i++)x[i]=m.c[i];for(int i=0;i<132;i++)if(x[i]){if(!b[i][i]){if(x[i]<0)for(int j=i;j<132;j++)x[j]=-x[j];b[i]=x;r++;units+=x[i]==1;break;}auto&p=b[i];while(x[i]){int64_t q=x[i]/p[i];for(int j=i;j<132;j++){__int128 v=(__int128)x[j]-(__int128)q*p[j];if(v<=-((__int128)1<<60)||v>=((__int128)1<<60)){cerr<<"overflow\n";exit(4);}x[j]=v;largest11=max(largest11,(int64_t)llabs(x[j]));}if(x[i]){units-=p[i]==1;if(x[i]<0)for(int j=i;j<132;j++)x[j]=-x[j];swap(x,p);units+=p[i]==1;}}}if(r==132&&units==132)break;}return {r,units};}
bool conn11(const A11&a){array<int,2048>count{};for(int i=0;i<11;i++){U s=a[i];if(pc(s)>5)return false;if(pc(s)==5&&++count[s]==2)return false;for(U t=s;t;t=(t-1)&s)if(pc(t)==4&&++count[t]==3)return false;}return true;}

#ifndef A93_SPLITS_LIBRARY
int main(){init11();ifstream f("order10_bad.txt");if(!f)return 1;unordered_set<V> all;long long generated=0;for(string l;getline(f,l);){V x=stoull(l);Adj a=decode(x,10);for(int w=0;w<10;w++){U C=1023&~(a[w]|(1u<<w));int d=pc(C);assert(d>=5&&d<=9);for(U A=C;A;A=(A-1)&C)if(pc(A)==4){U forced=C^A;if(d<=8){int need=8-d;for(U inter=A;;inter=(inter-1)&A){if(pc(inter)==need){U B=forced|inter;if(A<B){A11 b{};for(int i=0;i<10;i++)if(i!=w)for(int j=i+1;j<10;j++)if(j!=w&&(a[i]>>j&1)){b[i]|=1u<<j;b[j]|=1u<<i;}for(int i=0;i<10;i++)if(i!=w){if(!(A>>i&1)){b[i]|=1u<<w;b[w]|=1u<<i;}if(!(B>>i&1)){b[i]|=1u<<10;b[10]|=1u<<i;}}assert(conn11(b));all.insert(canon(b,11));generated++;}}if(!inter)break;}}
 else{U B=forced;A11 b{};for(int i=0;i<10;i++)if(i!=w)for(int j=i+1;j<10;j++)if(j!=w&&(a[i]>>j&1)){b[i]|=1u<<j;b[j]|=1u<<i;}for(int i=0;i<10;i++)if(i!=w){if(!(A>>i&1)){b[i]|=1u<<w;b[w]|=1u<<i;}if(!(B>>i&1)){b[i]|=1u<<10;b[10]|=1u<<i;}}assert(conn11(b));all.insert(canon(b,11));generated++;}}}}
 cout<<"generated="<<generated<<" types="<<all.size()<<endl;vector<V>v(all.begin(),all.end());sort(v.begin(),v.end());map<int,long long>hist;long long bad=0,nonunit=0;ofstream g("order11_split_bad.txt");for(V x:v){auto[r,u]=rankZ11(x);hist[r]++;if(r<132||u<r){bad++;if(u<r)nonunit++;g<<x<<" rank="<<r<<" units="<<u<<endl;}}cout<<"bad="<<bad<<" nonunit="<<nonunit<<" rows="<<used11<<" largest="<<largest11<<endl;for(auto[r,c]:hist)cout<<"rank "<<r<<" count "<<c<<endl;assert(generated==20126&&all.size()==4801&&bad==0&&nonunit==0&&used11==2764071&&largest11==7);return 0;}

#endif
