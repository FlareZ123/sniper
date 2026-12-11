
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
#include <chrono>
using namespace std;
int p,kmax;
int mod(long long x){int y=x%p;return y<0?y+p:y;}
int pw(int x,int d){int r=1;while(d--)r=mod(r*x);return r;}
bool prime(int x){for(int i=2;i*i<=x;i++)if(x%i==0)return false;return x>=2;}
vector<int> reps(int d){
 vector<int> out;vector<bool> used(p);
 for(int a=1;a<p;a++)if(!used[a]){out.push_back(a);for(int x=1;x<p;x++)used[mod(a*pw(x,d))]=true;}
 return out;
}
vector<int> root_reps(int d,int e){
 vector<int> H;for(int s=1;s<p;s++)if(pw(s,d)==1)H.push_back(pw(s,e));
 vector<int> out;vector<bool> seen(p);
 for(int b=1;b<p;b++)if(!seen[b]){out.push_back(b);for(int h:H)seen[mod(b*h)]=true;}
 return out;
}
using Bitmap=vector<uint8_t>;
using Profiles=vector<vector<Bitmap>>;
using Vals=vector<vector<vector<int>>>;
int maxv,half;
vector<vector<int>> mult, powers;
void prepare(){
 half=p/2;maxv=p*p/4;
 mult.assign(p,vector<int>(p));
 for(int a=0;a<p;a++)for(int x=0;x<p;x++)mult[a][x]=mod(a*x);
 powers.assign(6,vector<int>(p));
 for(int d=1;d<=5;d++)for(int x=0;x<p;x++)powers[d][x]=pw(x,d);
}
void add_hist(Profiles&out,int d,const vector<int>&hist,int sum,int sq){
 assert(sum%p==0&&sq%p==0);
 int n=sum/p,q=sq/p;
 for(int c=0;c<p;c++){
  if(n>=1&&n<=half){
   int v=q-n*n;assert(v>=0&&v<=maxv);
   out[d][n][v]=1;
  }
  int z=hist[p-1-c];
  q+=2*n+1-p*z;n+=1-z;
 }
}
void add_base(Profiles&out,int d,const vector<int>&r){
 vector<int> h(p);int s=0,q=0;
 for(int x:r){h[x]++;s+=x;q+=x*x;}
 add_hist(out,d,h,s,q);
}
Vals gen(int dmax){
 prepare();
 Profiles out(dmax+1,vector<Bitmap>(half+1,Bitmap(maxv+1)));
 vector<int> r(p);
 for(int d=1;d<=min(dmax,4);d++)for(int a:reps(d)){
  for(int b=0;b<(d==4?p:1);b++)for(int c=0;c<(d>=3?p:1);c++){
   for(int x=0;x<p;x++)r[x]=mod(a*powers[d][x]+b*powers[2][x]+c*x);
   add_base(out,d,r);
  }
 }
 if(dmax>=5){
  auto B=root_reps(5,3),C=root_reps(5,2),D=root_reps(5,1);
  B.insert(B.begin(),0);
  uint64_t bases=0;
  vector<int> r0(p),r1(p),hist(p);
  for(int a:reps(5))for(int b:B){
   for(int x=0;x<p;x++)r0[x]=mod(a*powers[5][x]+b*powers[3][x]);
   vector<int> Cs;
   if(b){for(int c=0;c<p;c++)Cs.push_back(c);}
   else{Cs=C;Cs.insert(Cs.begin(),0);}
   for(int c:Cs){
    for(int x=0;x<p;x++)r1[x]=mod(r0[x]+c*powers[2][x]);
    vector<int> Ds;
    if(b||c){for(int d=0;d<p;d++)Ds.push_back(d);}
    else{Ds=D;Ds.insert(Ds.begin(),0);}
    // The full d range is common. For it, update each input residue by x
    // without integer division; the rare stabilized case uses mult.
    for(int d:Ds){
     fill(hist.begin(),hist.end(),0);
     int s=0,q=0;
     const auto& dx=mult[d];
     for(int x=0;x<p;x++){
      int r=r1[x]+dx[x];if(r>=p)r-=p;
      hist[r]++;s+=r;q+=r*r;
     }
     add_hist(out,5,hist,s,q);bases++;
    }
   }
  }
  cout<<" bases5="<<bases;
 }
 Vals ans(dmax+1,vector<vector<int>>(half+1));
 for(int d=1;d<=dmax;d++)for(int n=1;n<=half;n++)for(int v=0;v<=maxv;v++)if(out[d][n][v])ans[d][n].push_back(v);
 return ans;
}
bool reach_rec(const vector<int>&v,int k,int target,int start=0){
 if(k==0)return target==0;
 if(start>=int(v.size())||k*v[start]>target||k*v.back()<target)return false;
 if(k==1)return binary_search(v.begin()+start,v.end(),target);
 for(int i=start;i<int(v.size())&&k*v[i]<=target;i++){
  if(v[i]+(k-1)*v.back()<target)continue;
  if(reach_rec(v,k-1,target-v[i],i))return true;
 }
 return false;
}

#include <unordered_map>
#include <functional>
using Dir=array<int,7>;
struct Prof{int b,c,d,e,v;};
using List=vector<Prof>;
using Table=vector<vector<vector<List>>>; // n,a,b
int inverse(int a){assert(mod(a));return pw(mod(a),p-2);}
array<int,2> form(int t){return t==p?array<int,2>{0,1}:array<int,2>{1,t};}
int det(array<int,2> a,array<int,2> b){return mod(a[0]*b[1]-a[1]*b[0]);}
int change(int t,int a,int b,int c){
 auto T=form(t),A=form(a),B=form(b),C=form(c);int d=det(T,A);if(!d)return p;
 return mod(det(T,B)*det(C,A)*inverse(mod(d*det(C,B))));
}
vector<Dir> orbit_reps(){
 set<array<int,4>> seen;vector<Dir> ans;
 for(int s=2;s<p;s++)for(int t=s+1;t<p;t++)for(int u=t+1;u<p;u++)for(int v=u+1;v<p;v++){
  if(seen.count({s,t,u,v}))continue;
  Dir ds={p,0,1,s,t,u,v};ans.push_back(ds);
  for(int a:ds)for(int b:ds)if(a!=b)for(int c:ds)if(c!=a&&c!=b){
   vector<int> w;for(int x:ds){int y=change(x,a,b,c);if(y!=p&&y!=0&&y!=1)w.push_back(y);}
   assert(w.size()==4);sort(w.begin(),w.end());seen.insert({w[0],w[1],w[2],w[3]});
  }
 }
 assert(seen.size()==(size_t)(p-2)*(p-3)*(p-4)*(p-5)/24);
 return ans;
}
Table genfull(const vector<int>&caps){
 Table out(half+1,vector<vector<List>>(p,vector<List>(p)));
 vector<int> hist(p),r0(p),r1(p);
 for(int a=1;a<p;a++)for(int b=0;b<p;b++){
  for(int x=0;x<p;x++)r0[x]=mod(a*powers[5][x]+b*powers[3][x]);
  for(int c=0;c<p;c++){
   for(int x=0;x<p;x++)r1[x]=mod(r0[x]+c*powers[2][x]);
   for(int d=0;d<p;d++){
    fill(hist.begin(),hist.end(),0);int s=0,q=0;
    for(int x=0;x<p;x++){int r=r1[x]+mult[d][x];if(r>=p)r-=p;hist[r]++;s+=r;q+=r*r;}
    assert(s%p==0&&q%p==0);int n=s/p,V=q/p;
    for(int e=0;e<p;e++){
     if(n>=1&&n<=half&&caps[n]>=0){
      int v=V-n*n;assert(v>=0);
      if(v<=caps[n])out[n][a][b].push_back({b,c,d,e,v});
     }
     int z=hist[p-1-e];V+=2*n+1-p*z;n+=1-z;
    }
   }
  }
 }
 for(auto& u:out)for(auto& a:u)for(auto& b:a)sort(b.begin(),b.end(),[](auto x,auto y){return x.v<y.v;});
 return out;
}
Dir leading(const Dir&dirs,int L){
 Dir a;a[0]=mod(-L);
 for(int i=1;i<7;i++){
  int prod=1;for(int j=1;j<7;j++)if(j!=i)prod=mod(prod*(dirs[i]-dirs[j]));
  a[i]=mod(L*inverse(prod));
 }
 for(int r=0;r<=5;r++){
  int s=0;for(int i=1;i<7;i++)s=mod(s+a[i]*pw(dirs[i],r));
  if(r==5)s=mod(s+a[0]);assert(s==0);
 }
 return a;
}
template<int N> array<array<int,N>,N> invert(array<array<int,N>,N> A){
 array<array<int,2*N>,N> M{};
 for(int i=0;i<N;i++){for(int j=0;j<N;j++)M[i][j]=A[i][j];M[i][i+N]=1;}
 for(int j=0;j<N;j++){
  int k=j;while(k<N&&!M[k][j])k++;assert(k<N);swap(M[j],M[k]);
  int v=inverse(M[j][j]);for(auto& x:M[j])x=mod(x*v);
  for(int i=0;i<N;i++)if(i!=j){int v=M[i][j];for(int c=0;c<2*N;c++)M[i][c]=mod(M[i][c]-v*M[j][c]);}
 }
 array<array<int,N>,N> B{};for(int i=0;i<N;i++)for(int j=0;j<N;j++)B[i][j]=M[i][j+N];return B;
}
bool verify(const Dir& dirs,const Dir&a,int n,const array<Prof,7>&pr){
 vector<array<int,2>> pts;
 for(int x=0;x<p;x++)for(int y=0;y<p;y++){
  int W=0;for(int i=0;i<7;i++){
   int t=dirs[i]==p?y:mod(x+dirs[i]*y);
   W+=mod(a[i]*pw(t,5)+pr[i].b*pw(t,3)+pr[i].c*pw(t,2)+pr[i].d*t+pr[i].e);
  }
  assert(W==6*n||W==6*n+p);if(W==6*n+p)pts.push_back({x,y});
 }
 assert(pts.size()==(size_t)p*n);
 vector<int> spec;
 for(int t=0;t<=p;t++){
  vector<int> h(p);for(auto pt:pts)++h[t==p?pt[1]:mod(pt[0]+t*pt[1])];
  if(!all_of(h.begin(),h.end(),[&](int v){return v==n;}))spec.push_back(t);
 }
 Dir temp=dirs;sort(temp.begin(),temp.end());assert(equal(spec.begin(),spec.end(),temp.begin(),temp.end()));
 cout<<"WITNESS p="<<p<<" n="<<n<<" dirs:";
 for(int t:dirs)cout<<" "<<t;cout<<" leading:";for(int x:a)cout<<" "<<x;
 cout<<" profiles(b,c,d,e,v):";for(auto x:pr)cout<<" ("<<x.b<<","<<x.c<<","<<x.d<<","<<x.e<<","<<x.v<<")";
 cout<<" size "<<pts.size()<<endl;return true;
}
struct Key{array<int,6> r;int v;};
Key makekey(int dir,Prof pr){
 auto uv=form(dir);int u=uv[0],w=uv[1];
 return {{mod(pr.c*u*u),mod(pr.c*u*w),mod(pr.c*w*w),mod(pr.d*u),mod(pr.d*w),pr.e},pr.v};
}
uint64_t encode(Key q){assert(q.v>=0);uint64_t x=q.v;for(int r:q.r)x=x*p+r;return x;}
Key add(Key a,const Key&b){for(int i=0;i<6;i++)a.r[i]=mod(a.r[i]+b.r[i]);a.v+=b.v;return a;}
Key comp(Key a,int n){for(int i=0;i<6;i++)a.r[i]=mod((i==5?6*n:0)-a.r[i]);a.v=n*(p-n)-a.v;return a;}
struct Counters{uint64_t groups=0,left=0,right=0;};
bool group_join(const Dir&dirs,const Dir&a,int n,const array<const List*,7>&ls,Counters&count){
 int T=n*(p-n),mv=0;
 for(auto l:ls){if(l->empty())return false;mv+=l->front().v;}
 if(mv>T)return false;
 count.groups++;int slack=T-mv;
 array<vector<Key>,7> ks;array<int,7> mins;
 for(int i=0;i<7;i++){
  mins[i]=ls[i]->front().v;
  for(auto pr:*ls[i])if(pr.v<=mins[i]+slack)ks[i].push_back(makekey(dirs[i],pr));else break;
 }
 // Partition by approximate product; use up to 3 versus 4 profiles.
 array<int,7> ids={0,1,2,3,4,5,6};
 vector<int> L,R;unsigned __int128 best=~(unsigned __int128)0;
 for(int m=0;m<128;m++)if(__builtin_popcount((unsigned)m)==3){
  vector<int> A,B;unsigned __int128 x=1,y=1;
  for(int i=0;i<7;i++)if(m&(1<<i)){A.push_back(i);x*=ks[i].size();}else{B.push_back(i);y*=ks[i].size();}
  if(x+y<best){best=x+y;if(x<=y){L=A;R=B;}else{L=B;R=A;}}
 }
 unordered_map<uint64_t,array<int,7>> H;
 array<int,7> idx{};idx.fill(-1);
 auto enum_side=[&](const vector<int>&side,int cap,auto&& visit){
  vector<int> suffix(side.size()+1);
  for(int j=(int)side.size()-1;j>=0;j--)suffix[j]=suffix[j+1]+mins[side[j]];
  auto dfs=[&](auto&&self,int j,Key q)->bool{
   if(j==(int)side.size())return visit(q);
   int i=side[j];
   for(int z=0;z<(int)ks[i].size();z++){
    if(q.v+ks[i][z].v+suffix[j+1]>cap)break;
    idx[i]=z;
    if(self(self,j+1,add(q,ks[i][z])))return true;
   }
   idx[i]=-1;return false;
  };
  return dfs(dfs,0,Key{});
 };
 int ml=0,mr=0;for(int i:L)ml+=mins[i];for(int i:R)mr+=mins[i];
 enum_side(L,T-mr,[&](Key q){H.emplace(encode(q),idx);count.left++;return false;});
 return enum_side(R,T-ml,[&](Key q){
  count.right++;auto it=H.find(encode(comp(q,n)));if(it==H.end())return false;
  array<Prof,7> pr;
  for(int i:L)pr[i]=(*ls[i])[it->second[i]];
  for(int i:R)pr[i]=(*ls[i])[idx[i]];
  verify(dirs,a,n,pr);return true;
 });
}
bool search(int q,int nstart=0){
 p=q;auto V=gen(5);
 vector<int> caps(half+1,-1),validn;
 for(int n=1;n<=half;n++)if(n>=nstart&&reach_rec(V[5][n],7,n*(p-n))){validn.push_back(n);caps[n]=n*(p-n)-6*V[5][n][0];}
 auto tab=genfull(caps);auto D=orbit_reps();auto scales=reps(5);
 cout<<"p="<<p<<" orbits="<<D.size()<<" scales="<<scales.size()<<endl;
 for(int n:validn){
  Counters count;uint64_t cases=0;
  for(const auto&dirs:D)for(int L:scales){
   auto a=leading(dirs,L);
   array<array<int,3>,4>A{},M{};array<array<int,4>,4>B{};
   for(int i=0;i<7;i++){
    auto u=form(dirs[i]);
    for(int r=0;r<4;r++){
     int c=mod(pw(u[0],3-r)*pw(u[1],r));if(i<3)A[r][i]=c;else B[r][i-3]=c;
    }
   }
   auto BI=invert<4>(B);
   for(int i=0;i<4;i++)for(int j=0;j<3;j++)for(int k=0;k<4;k++)M[i][j]=mod(M[i][j]-BI[i][k]*A[k][j]);
   cases++;
   auto& g=tab[n];
   for(int b0=0;b0<p;b0++)if(!g[a[0]][b0].empty())
    for(int b1=0;b1<p;b1++)if(!g[a[1]][b1].empty())
     for(int b2=0;b2<p;b2++)if(!g[a[2]][b2].empty()){
      int b[7]={b0,b1,b2,0,0,0,0};
      for(int i=0;i<4;i++)b[i+3]=mod(M[i][0]*b0+M[i][1]*b1+M[i][2]*b2);
      array<const List*,7> ls;
      for(int i=0;i<7;i++)ls[i]=&g[a[i]][b[i]];
      if(group_join(dirs,a,n,ls,count)){
       cout<<"n="<<n<<" cases="<<cases<<" groups="<<count.groups<<" left="<<count.left<<" right="<<count.right<<endl;
       return true;
      }
     }
  }
  cout<<"n="<<n<<" cases="<<cases<<" groups="<<count.groups<<" left="<<count.left<<" right="<<count.right<<endl;
 }
 return false;
}

void moment_scan(){
 for(p=41;p<=195;p++)if(prime(p)){
  auto V=gen(5);vector<int> low,high;
  for(int n=1;n<=half;n++){
   vector<int> l;for(int d=1;d<5;d++)l.insert(l.end(),V[d][n].begin(),V[d][n].end());
   sort(l.begin(),l.end());l.erase(unique(l.begin(),l.end()),l.end());
   if(reach_rec(l,7,n*(p-n)))low.push_back(n);
   if(reach_rec(V[5][n],7,n*(p-n)))high.push_back(n);
  }
  cout<<" MOMENTS p="<<p<<" low:";for(int n:low)cout<<" "<<n;
  cout<<" quintic:";for(int n:high)cout<<" "<<n;cout<<endl;
  assert(low.empty());
  if(p==41){assert((high==vector<int>{20}));assert(V[5][20][0]==60);}
  else if(p==43)assert((high==vector<int>{18,19,20,21}));
  else if(p==47)assert((high==vector<int>{19,21,22,23}));
  else assert(high.empty());
 }
}
int main(){
 moment_scan();
 assert(!search(47));
 assert(!search(43));
 assert(search(41));
 cout<<"PASS: T7=41; p41 endpoint reduced to n20 and seven quintic variances v=60."<<endl;
}
