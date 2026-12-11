#include <bits/stdc++.h>
using namespace std;
// Usage: ./sds126-symmetry CYCLIC9 TWISTED (0 or 1 each).
// Exact enumeration with automorphism (j,h)->(2j,phi(h)).
using P=array<int,18>;using S=array<int,36>;
struct F{uint32_t m;array<array<uint32_t,18>,3> sh;P p,avg;};
bool cyc,twist;int ad[18][18],phi[18];vector<int> fixed_points;
int addh(int x,int y){int z=cyc?(x%9+y%9)%9:(x%3+y%3)%3+3*((x/3%3+y/3%3)%3);return 9*((x/9)^(y/9))+z;}
uint32_t ph(uint32_t m){uint32_t r=0;for(int x=0;x<18;x++)if(m>>x&1)r|=1u<<phi[x];return r;}
F makef(uint32_t m){F f{};f.m=m;uint32_t u=m;for(int k=0;k<3;k++,u=ph(u)){for(int x=0;x<18;x++)if(u>>x&1)for(int h=0;h<18;h++)f.sh[k][h]|=1u<<ad[x][h];for(int h=0;h<18;h++){int v=__builtin_popcount(u&f.sh[k][h]);f.avg[h]+=v;if(!k)f.p[h]=v;}}return f;}
S sig(const F&a,const F&b,const F&c,bool need){S ret;const array<uint32_t,18>* fs[7]={&a.sh[0],&b.sh[0],&b.sh[1],&c.sh[0],&b.sh[2],&c.sh[2],&c.sh[1]};for(int h=0;h<18;h++){int e=a.p[h]+b.avg[h]+c.avg[h],q=0;for(int j=0;j<7;j++)q+=__builtin_popcount((*fs[(j+1)%7])[0]&(*fs[j])[h]);ret[h]=need?(h?28:77)-e:e;ret[18+h]=need?28-q:q;}return ret;}
struct Hash{template<size_t N>size_t operator()(const array<int,N>&a)const{uint64_t h=0x9e3779b97f4a7c15ULL;for(int x:a)h=(h^(uint64_t)(x+128))*0xbf58476d1ce4e5b9ULL;return h^(h>>32);}};
int main(int argc,char**argv){cyc=argc>1&&atoi(argv[1]);twist=argc>2&&atoi(argv[2]);for(int x=0;x<18;x++){int z=x%9;phi[x]=twist?9*(x/9)+(cyc?4*z%9:(z%3+z/3)%3+3*(z/3)):x;if(phi[x]==x)fixed_points.push_back(x);for(int y=0;y<18;y++)ad[x][y]=addh(x,y);}
 vector<F> af0[2],af[2],bf;map<P,vector<int>> by,canon;
 for(uint32_t x=0;x<512;x++)for(uint32_t y=0;y<512;y++){
  int a=__builtin_popcount(x),b=__builtin_popcount(y);uint32_t m=x|(y<<9);bool invariant=ph(m)==m;
  if(a==8&&b==1&&x==510&&invariant)af0[0].push_back(makef(m));
  if(a==1&&b==1)af[0].push_back(makef(m));
  if(a==2&&b==7&&(twist?x==(cyc?9:3):(x==3||(cyc&&x==9)))&&invariant)af0[1].push_back(makef(m));
  if(a==2&&b==0)af[1].push_back(makef(m));
  if(a==4&&b==4){F f=makef(m);int i=bf.size();bf.push_back(f);by[f.avg].push_back(i);if(invariant){bool is=true;for(int h:fixed_points)if(f.sh[0][h]<m)is=false;if(is)canon[f.p].push_back(i);}}
 }
 cerr<<"cyclic9="<<cyc<<" twisted="<<twist<<" B profiles="<<by.size()<<" B0 profiles="<<canon.size()<<"\n";
 for(int t=0;t<2;t++){
  unordered_map<S,array<uint32_t,3>,Hash> want;set<P> targets;
  for(auto&a:af0[t])for(auto&b:af[t])for(auto&c:af[t]){S s=sig(a,b,c,true);if(*min_element(s.begin(),s.end())<0)continue;P p;copy_n(s.begin(),18,p.begin());want.try_emplace(s,array<uint32_t,3>{a.m,b.m,c.m});targets.insert(p);}
  cerr<<"type "<<t+1<<" A signatures "<<want.size()<<" targets "<<targets.size()<<"\n";
  long long trials=0,prof=0;
  for(auto&p:targets)for(auto&[p0,l0]:canon)for(auto&[p1,l1]:by){P p2;bool ok=true;for(int j=0;j<18;j++){int v=p[j]-p0[j]-p1[j];if(v<0){ok=false;break;}p2[j]=v;}if(!ok)continue;auto it=by.find(p2);if(it==by.end())continue;prof++;for(int i:l0)for(int j:l1)for(int k:it->second){trials++;S s=sig(bf[i],bf[j],bf[k],false);auto a=want.find(s);if(a!=want.end()){cout<<"FOUND type "<<t+1<<"\nA masks ";for(int v:a->second)cout<<v<<" ";cout<<"\nB masks "<<bf[i].m<<" "<<bf[j].m<<" "<<bf[k].m<<"\n";return 0;}}}
  cout<<"type "<<t+1<<" exhausted "<<prof<<" profile triples and "<<trials<<" translated-normalized B triples\n";
 }
}
