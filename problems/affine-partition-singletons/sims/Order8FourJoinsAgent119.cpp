#include <bits/stdc++.h>
using namespace std;
int md(int a){a%=17;return a<0?a+17:a;}
int pw(int a,int k){int b=1;while(k--){b=b*a%17;}return b;}
int inv(int a){assert(a);return pw(a,15);}
int cc[]={1,4,13,16};
using V4=array<int,5>;using V8=array<int,9>;using Vec=array<int,2>;using Mat=array<int,4>;
Vec uv(int t){return t==17?Vec{0,1}:Vec{1,t};}
pair<int,int> trans(int t,Mat m){auto v=uv(t);int x=md(m[0]*v[0]+m[1]*v[1]),y=md(m[2]*v[0]+m[3]*v[1]);return x?pair<int,int>{y*inv(x)%17,x}:pair<int,int>{17,y};}
int tr(int t,int ty){return trans(t,ty?Mat{0,3,1,0}:Mat{1,0,0,16}).first;}
int enc(V4 a){int r=0;for(int x:a)r=r*17+x;return r;}
V4 dec(int r){V4 a;for(int j=4;j>=0;j--){a[j]=r%17;r/=17;}return a;}
int evalP(int mask,int t){auto v=uv(t);int z=1;for(int i=0;i<18;i++)if(mask>>i&1)z=z*md(i==17?v[0]:v[1]-i*v[0])%17;return z;}
template<size_t K>array<int,K> ray(int t){array<int,K>a{};auto v=uv(t);for(int i=0;i<(int)K;i++)a[i]=pw(v[0],K-1-i)*pw(v[1],i)%17;return a;}
template<size_t K>uint64_t code(array<int,K>a){uint64_t r=0;for(int x:a)r=r*17+x;return r;}
struct Orb{int t,c;V4 a;V8 b;};struct Prof{array<int,4> id;V4 a;V8 b;uint64_t mask;};
vector<int> masks(int ty){
 vector<Mat> G;
 if(!ty){for(int a=1;a<17;a++){G.push_back({1,0,0,a});G.push_back({0,1,a,0});}}
 else for(int a=0;a<17;a++)for(int b=0;b<17;b++)if(a||b)G.push_back({a,3*b%17,b,a});
 vector<int>r;
 for(int m=0;m<(1<<18);m++)if(__builtin_popcount((unsigned)m)==4){
  bool ok=1;for(int t=0;t<18;t++)if((m>>t&1)!=(m>>tr(t,ty)&1))ok=0;if(!ok)continue;
  int canon=m;for(auto g:G){int s=0;for(int t=0;t<18;t++)if(m>>t&1)s|=1<<trans(t,g).first;canon=min(canon,s);}if(canon==m)r.push_back(m);
 }return r;
}
// Coefficient weights for homogeneous interpolation using d+1 sample directions.
vector<int> weights(vector<int> a,int t){vector<int>w;auto u=uv(t);for(int i=0;i<(int)a.size();i++){auto v=uv(a[i]);int num=1,den=1;for(int j=0;j<(int)a.size();j++)if(j!=i){auto s=uv(a[j]);num=num*md(s[0]*u[1]-s[1]*u[0])%17;den=den*md(s[0]*v[1]-s[1]*v[0])%17;}w.push_back(num*inv(den)%17);}return w;}
long long tested=0,leaves=0,pass8=0,nonempty=0;long long maxprod=0;
int main(int argc,char**argv){
 int selty=argc>1?atoi(argv[1]):-1,selm=argc>2?atoi(argv[2]):-1;
 for(int ty=0;ty<2;ty++){
  if(selty>=0&&ty!=selty)continue;
  Mat J=ty?Mat{0,3,1,0}:Mat{1,0,0,16};auto ms=masks(ty);cerr<<"TYPE "<<ty<<" MASKS";for(int m:ms)cerr<<" "<<m;cerr<<"\n";
  for(int wm:ms){
   if(selm>=0&&wm!=selm)continue;
   vector<Orb> orbs;int ids[18][17];memset(ids,-1,sizeof(ids));
   for(int t=0;t<18;t++)if(!(wm>>t&1))for(int c:cc){Orb o{t,c,ray<5>(t),ray<9>(t)};for(auto &x:o.a)x=x*c%17;for(auto &x:o.b)x=x*c*c%17;ids[t][c]=orbs.size();orbs.push_back(o);}
   int nn=orbs.size();assert(nn==56);
   vector<Prof> prof;unordered_map<int,vector<int>> by4;unordered_map<uint64_t,int> bymask;
   for(int i=0;i<nn;i++)for(int j=i+1;j<nn;j++)for(int k=j+1;k<nn;k++)for(int l=k+1;l<nn;l++){
    if(orbs[i].t==orbs[l].t)continue;
    Prof a{};a.id={i,j,k,l};
    for(int z:a.id){a.mask|=1ull<<z;for(int t=0;t<5;t++)a.a[t]=(a.a[t]+orbs[z].a[t])%17;for(int t=0;t<9;t++)a.b[t]=(a.b[t]+orbs[z].b[t])%17;}
    int v=enc(a.a);if(!v)continue;by4[v].push_back(prof.size());bymask[a.mask]=prof.size();prof.push_back(a);
   }
   // Transform profile under A=(J,2J), normalized in U at u.
   vector<vector<int>> maps(18,vector<int>(nn));
   for(int u=0;u<18;u++){int lu=trans(u,J).second;for(int j=0;j<nn;j++){auto[t,lw]=trans(orbs[j].t,J);int c=orbs[j].c*pw(md(2*lw*inv(lu)),4)%17;assert(ids[t][c]>=0);maps[u][j]=ids[t][c];}}
   for(int um:ms){
    long long btested=tested,bleaves=leaves,bpass8=pass8,bnonempty=nonempty;
    vector<int> reps,unused;
    for(int u=0;u<18;u++)if(!(um>>u&1)){unused.push_back(u);if(u<=tr(u,ty))reps.push_back(u);}
    int nr=reps.size();int g[18];for(int u:unused)g[u]=evalP(um,u);
    vector<vector<int>> trp(nr,vector<int>(prof.size(),-1));
    for(int r=0;r<nr;r++){int u=reps[r];for(int j=0;j<(int)prof.size();j++){uint64_t m=0;for(int z:prof[j].id)m|=1ull<<maps[u][z];auto it=bymask.find(m);assert(it!=bymask.end());trp[r][j]=it->second;}}
    // Enumerate all possible nonzero constant fourth-moment tensors.
    for(auto &kv:by4){
     auto c=dec(kv.first);for(auto &x:c)x=x*inv(g[reps[0]])%17;
     vector<vector<int>> dom(nr);bool ok=1;
     for(int r=0;r<nr;r++){
      int u=reps[r],v=tr(u,ty);V4 a=c,b=c;for(int &x:a)x=x*g[u]%17;for(int &x:b)x=x*g[v]%17;
      auto it=by4.find(enc(a));if(it==by4.end()){ok=0;break;}
      for(int p:it->second){int q=trp[r][p];if((u!=v||p==q)&&prof[q].a==b)dom[r].push_back(p);}
      if(dom[r].empty()){ok=0;break;}
     }
     if(!ok)continue;nonempty++;
     // Choose the least-product collection of representative domains providing >=5 actual samples.
     int best=-1;long long prod=LLONG_MAX;
     for(int m=1;m<(1<<nr);m++){int sz=0;long long x=1;for(int r=0;r<nr;r++)if(m>>r&1){sz+=1+(reps[r]!=tr(reps[r],ty));if(x>prod/(long long)dom[r].size()){x=prod;break;}x*=dom[r].size();}if(sz>=5&&x<prod){prod=x;best=m;}}
     assert(best>=0);maxprod=max(maxprod,prod);tested++;
     vector<int> anchor,as;for(int r=0;r<nr;r++)if(best>>r&1){anchor.push_back(r);as.push_back(reps[r]);if(reps[r]!=tr(reps[r],ty))as.push_back(tr(reps[r],ty));}
     vector<int> basis(as.begin(),as.begin()+5);vector<vector<int>> w(18);
     for(int u:unused){w[u]=weights(basis,u);for(int j=0;j<5;j++)w[u][j]=w[u][j]*g[u]%17*inv(g[basis[j]])%17;}
     vector<unordered_map<uint64_t,vector<int>>> lookup(nr);for(int r=0;r<nr;r++)for(int p:dom[r])lookup[r][code(prof[p].b)].push_back(p);
     int chosen[18];fill(chosen,chosen+18,-1);
     function<void(int)> complete=[&](int j){
      if(j<(int)anchor.size()){int r=anchor[j],u=reps[r],v=tr(u,ty);for(int p:dom[r]){chosen[u]=p;chosen[v]=trp[r][p];complete(j+1);}chosen[u]=chosen[v]=-1;return;}
      leaves++;
      for(int u:unused){
       V8 b{};for(int j=0;j<5;j++)for(int k=0;k<9;k++)b[k]=(b[k]+w[u][j]*prof[chosen[basis[j]]].b[k])%17;
       if(chosen[u]>=0){if(prof[chosen[u]].b!=b)return;}
       else if(u<=tr(u,ty)){int r=find(reps.begin(),reps.end(),u)-reps.begin();if(!lookup[r].count(code(b)))return;}
      }
      pass8++;cout<<"SURVIVE "<<ty<<" "<<um<<" "<<wm<<" "<<kv.first<<"\n";
     };complete(0);
    }
    cerr<<"CASE "<<ty<<" "<<um<<" "<<wm<<" domains="<<nonempty-bnonempty<<" tested="<<tested-btested<<" leaves="<<leaves-bleaves<<" pass8="<<pass8-bpass8<<" maxprod="<<maxprod<<"\n";
   }
  }
 }
 cerr<<"FINAL "<<nonempty<<" "<<tested<<" "<<leaves<<" "<<pass8<<"\n";
}
