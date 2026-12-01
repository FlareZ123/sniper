#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <numeric>
#include <string>
#include <unordered_set>
#include <vector>
using namespace std;
using Mask=uint16_t;using Code=uint64_t;constexpr int MAX=11;
struct Graph{int n=0;array<Mask,MAX>a{};};
Graph decode(Code c,int n){Graph g;g.n=n;int p=0;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++,p++)if(c>>p&1){g.a[i]|=1u<<j;g.a[j]|=1u<<i;}return g;}
struct Part{int k=0;array<Mask,MAX>c{};};
Part refine(const Graph&g,Part p){for(;;){Part q;for(int i=0;i<p.k;i++){if(!(p.c[i]&(p.c[i]-1))){q.c[q.k++]=p.c[i];continue;}array<pair<Code,Mask>,MAX> ks;int l=0;for(Mask m=p.c[i];m;m&=m-1){int v=countr_zero(m);Code z=0;for(int j=0;j<p.k;j++)z=(z<<4)|popcount(Mask(g.a[v]&p.c[j]));ks[l++]={z,Mask(1u<<v)};}sort(ks.begin(),ks.begin()+l);Code prev=~Code(0);for(int j=0;j<l;j++){if(j==0||ks[j].first!=prev)q.c[q.k++]=ks[j].second;else q.c[q.k-1]|=ks[j].second;prev=ks[j].first;}}
 if(q.k==p.k)return q;p=q;}}
Code canon_rec(const Graph&g,Part p){p=refine(g,p);if(p.k==g.n){Code code=0;int t=0;for(int i=0;i<g.n;i++){int v=countr_zero(p.c[i]);for(int j=i+1;j<g.n;j++,t++)if(g.a[v]&p.c[j])code|=1ull<<t;}return code;}
 int i=-1,z=MAX+1;for(int j=0;j<p.k;j++){int s=popcount(p.c[j]);if(s>1&&s<z){i=j;z=s;}}Code best=~Code(0);Mask reps=0;for(Mask m=p.c[i];m;m&=m-1){int v=countr_zero(m);Mask bv=1u<<v;bool twin=false;for(Mask rr=reps;rr;rr&=rr-1){int u=countr_zero(rr);Mask bu=1u<<u;if(!((g.a[u]^g.a[v])&~(bu|bv))){twin=true;break;}}if(twin)continue;reps|=bv;Part q;q.k=p.k+1;for(int j=0;j<i;j++)q.c[j]=p.c[j];q.c[i]=bv;q.c[i+1]=p.c[i]^bv;for(int j=i+1;j<p.k;j++)q.c[j+1]=p.c[j];best=min(best,canon_rec(g,q));}return best;}
Code canon(const Graph&g){Part p;p.k=1;p.c[0]=(1u<<g.n)-1;return canon_rec(g,p);}
vector<Code> readcodes(string f){ifstream in(f,ios::binary|ios::ate);if(!in){cerr<<"cannot read "<<f<<"\n";exit(2);}auto bytes=in.tellg();assert(bytes%8==0);vector<Code> v(bytes/8);in.seekg(0);in.read((char*)v.data(),bytes);return v;}
void writecodes(string f,const vector<Code>&v){ofstream out(f,ios::binary);out.write((const char*)v.data(),v.size()*8);assert(out.good());}
bool connected(const Graph&g){Mask seen=1,old=0;while(seen!=old){old=seen;for(Mask b=seen;b;b&=b-1)seen|=g.a[countr_zero(b)];}return seen==Mask((1u<<g.n)-1);}
struct Profile{array<uint16_t,2*MAX+2>v{};bool operator<(const Profile&p)const{return v<p.v;}bool operator==(const Profile&p)const{return v==p.v;}};
Profile prof(const Graph&g){Profile p;const int n=g.n,full=(1<<n)-1;array<unsigned char,1<<MAX> ok{};ok[0]=1;p.v[0]=1;p.v[MAX+1]=1;for(int w=1;w<=full;w++){int k=popcount(unsigned(w));bool r=k==1,s=false;for(Mask b=full^w;b;b&=b-1){int u=countr_zero(b);Mask t=w&~g.a[u];if(!t)s=true;else if(!r&&!(t&(t-1))&&ok[w^t])r=true;if(r&&s)break;}if(r){ok[w]=1;p.v[k]++;p.v[MAX+1+k]+=s;}}return p;}
int main(int argc,char**argv){string mode=argv[1];int n=atoi(argv[2]);if(mode=="gen"){if(n==1){writecodes("g1.bin",{0});return 0;}auto parent=readcodes("g"+to_string(n-1)+".bin");size_t start=argc>3?stoull(argv[3]):0,end=argc>4?min<size_t>(parent.size(),stoull(argv[4])):parent.size();string file=argc>5?argv[5]:"g"+to_string(n)+".bin";unordered_set<Code> seen;seen.reserve(min<size_t>((end-start)*(1ull<<(n-1)),15000000));for(size_t i=start;i<end;i++){Graph g=decode(parent[i],n-1);g.n=n;for(Mask b=0;b<(1u<<(n-1));b++){g.a[n-1]=b;for(int j=0;j<n-1;j++){g.a[j]&=~(1u<<(n-1));if(b>>j&1)g.a[j]|=1u<<(n-1);}seen.insert(canon(g));}}vector<Code> out(seen.begin(),seen.end());sort(out.begin(),out.end());writecodes(file,out);cout<<"n="<<n<<" parents="<<end-start<<" codes="<<out.size()<<"\n";
}else if(mode=="profile"){auto v=readcodes("g"+to_string(n)+".bin");size_t start=argc>3?stoull(argv[3]):0,end=argc>4?min<size_t>(v.size(),stoull(argv[4])):v.size();string file=argc>5?argv[5]:"p"+to_string(n)+".txt";vector<pair<Profile,Code>>p;size_t conn=0;for(size_t i=start;i<end;i++){auto g=decode(v[i],n);if(!connected(g))continue;conn++;p.emplace_back(prof(g),v[i]);}sort(p.begin(),p.end(),[](auto&a,auto&b){return a.first<b.first||(a.first==b.first&&a.second<b.second);});ofstream out(file);size_t uniq=0;for(size_t i=0;i<p.size();i++){if(i&&p[i].first==p[i-1].first)continue;uniq++;out<<p[i].second;for(int k=0;k<=n;k++)out<<' '<<p[i].first.v[k];for(int k=0;k<=n;k++)out<<' '<<p[i].first.v[MAX+1+k];out<<'\n';}cout<<"n="<<n<<" codes="<<end-start<<" connected="<<conn<<" profiles="<<uniq<<"\n";
}else if(mode=="merge"){vector<Code> out;for(int i=3;i<argc;i++){auto v=readcodes(argv[i]);out.insert(out.end(),v.begin(),v.end());}sort(out.begin(),out.end());out.erase(unique(out.begin(),out.end()),out.end());writecodes("g"+to_string(n)+".bin",out);cout<<"n="<<n<<" merged="<<out.size()<<"\n";}else return 2;return 0;}
