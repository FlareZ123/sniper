#define main oldmain233
#include "kernel23394.cpp"
#undef main
#include <fstream>
using Tuple=array<int,12>;
using V4=array<int,4>;
V4 dec4(int x){V4 v;for(int&i:v){i=x%5;x/=5;}return v;}
int enc4(const V4&v){return v[0]+5*v[1]+25*v[2]+125*v[3];}
struct Frame {array<V4,4>b{},i{};int rank;};
Frame frame(const Tuple&t,int omit=-1){Frame f{};V4 p[4]{};bool used[4]{};for(int j=0;j<12&&f.rank<4;j++)if(j!=omit){auto v=dec4(t[j]);auto x=v;for(int k=0;k<4;k++)if(x[k]){if(!used[k]){used[k]=true;int z=inv(x[k]);for(int l=k;l<4;l++)p[k][l]=mod(z*x[l]);f.b[f.rank++]=v;break;}int z=x[k];for(int l=k;l<4;l++)x[l]=mod(x[l]-z*p[k][l]);}}if(f.rank!=4)return f;int a[4][8]{};for(int j=0;j<4;j++)for(int k=0;k<4;k++){a[j][k]=f.b[k][j];a[j][4+k]=j==k;}for(int k=0;k<4;k++){int l=k;while(!a[l][k])l++;for(int q=k;q<8;q++)swap(a[k][q],a[l][q]);int z=inv(a[k][k]);for(int q=k;q<8;q++)a[k][q]=mod(z*a[k][q]);for(int l=0;l<4;l++)if(l!=k&&a[l][k]){int z=a[l][k];for(int q=k;q<8;q++)a[l][q]=mod(a[l][q]-z*a[k][q]);}}for(int j=0;j<4;j++)for(int k=0;k<4;k++)f.i[j][k]=a[j][4+k];return f;}
int transform(int v,const Frame&f,bool back=false){auto x=dec4(v);V4 y{};for(int j=0;j<4;j++){int z=0;for(int k=0;k<4;k++)z+=(back?f.b[k][j]:f.i[j][k])*x[k];y[j]=mod(z);}return enc4(y);}
Tuple normalized(const Tuple&t,const Frame&f,int omit=-1){assert(f.rank==4);Tuple r{};for(int j=0;j<12;j++)if(j!=omit)r[j]=transform(t[j],f);return r;}
vector<array<int,12>> group94(){vector<array<int,12>>g;array<int,3>p{0,1,2};do{array<int,3>l{1,2,3};do{for(int a=0;a<4;a++)for(int b=0;b<4;b++){array<int,12>q{};int s[]={a,b,a^b};for(int r=0;r<3;r++)for(int j=0;j<4;j++)q[4*r+j]=4*p[r]+((j?l[j-1]:0)^s[r]);g.push_back(q);}}while(next_permutation(l.begin(),l.end()));}while(next_permutation(p.begin(),p.end()));assert(g.size()==576);return g;}
Tuple permute94(const Tuple&t,const array<int,12>&p){Tuple q{};for(int j=0;j<12;j++)q[j]=t[p[j]];return q;}
int main(int argc,char**argv){assert(argc>1);set<Tuple> raw,canon;for(int a=1;a<argc;a++){ifstream in(argv[a]);assert(in);string s;while(getline(in,s))if(s.rfind("TUPLE ",0)==0){assert(s.size()==54);Tuple t;for(int i=0;i<12;i++){V4 v;for(int j=0;j<4;j++)v[j]=s[6+4*i+j]-'0';t[i]=enc4(v);}assert(frame(t).rank==4);raw.insert(normalized(t,frame(t)));}}auto g=group94();cerr<<"raw "<<raw.size();while(!raw.empty()){Tuple t=*raw.begin(),best=t;for(auto&p:g){auto u=permute94(t,p);auto v=normalized(u,frame(u));best=min(best,v);raw.erase(v);}canon.insert(best);}cerr<<" canonical "<<canon.size()<<"\n";
 array<map<Tuple,set<int>>,12> lookup;uint64_t allorb=0,lowrank=0;for(auto&t:canon){set<Tuple>orb;for(auto&p:g){auto u=permute94(t,p);orb.insert(normalized(u,frame(u)));}allorb+=orb.size();for(auto&u:orb)for(int j=0;j<12;j++){auto f=frame(u,j);if(f.rank<4){lowrank++;continue;}lookup[j][normalized(u,f,j)].insert(transform(u[j],f));}}
 cerr<<"expanded orbit tuples "<<allorb<<" lowrank "<<lowrank<<"\n";assert(lowrank==0);map<int,uint64_t>hist;uint64_t total=0;for(auto&t:canon){for(int x:t)cout<<x<<" ";for(int j=0;j<12;j++){auto f=frame(t,j);auto k=normalized(t,f,j);auto&v=lookup[j].at(k);set<int>d;for(int x:v)d.insert(transform(x,f,true));assert(d.count(t[j]));cout<<d.size()<<" ";for(int x:d)cout<<x<<" ";hist[d.size()]++;total+=d.size();}cout<<"\n";}cerr<<"punctured total "<<total;for(auto[k,n]:hist)cerr<<" size "<<k<<":"<<n;cerr<<"\n";return 0;}
