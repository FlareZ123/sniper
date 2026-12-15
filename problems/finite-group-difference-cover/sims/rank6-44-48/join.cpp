// Exact meet-in-the-middle Fourier lift join. No time, node, or heuristic cutoffs.
#include <bits/stdc++.h>
using namespace std;using V=vector<int>;using B=basic_string<unsigned char>;
struct BH{size_t operator()(B const&s)const{size_t h=0xcbf29ce484222325ULL;for(auto a:s)h=(h^a)*0x100000001b3ULL;return h;}};
struct Key{uint64_t a,b;bool operator==(Key const&o)const{return a==o.a&&b==o.b;}};
struct KH{size_t operator()(Key const&x)const{return x.a*0x9e3779b97f4a7c15ULL+x.b;}};
B prof(V const&x){B p;for(int a:x)if(a)p.push_back(a);sort(p.begin(),p.end());return p;}
void fw(V&a){for(int s=1;s<(int)a.size();s*=2)for(int j=0;j<(int)a.size();j+=2*s)for(int i=0;i<s;i++){int x=a[j+i],y=a[j+s+i];a[j+i]=x+y;a[j+s+i]=x-y;}}
vector<unordered_map<B,bitset<300>,BH>> xm(6),ym(6);
vector<B> xps,yps;bitset<300> allowed[300];
vector<B> coarsen(B p,int N){
 array<int,25> c{};c[0]=N-p.size();for(int a:p)c[a]++;
 unordered_set<B,BH> out;B cur;
 function<void(int,int)> go=[&](int last,int minb){
  int a=0;while(a<25&&!c[a])a++;
  if(a==25){B t=cur;sort(t.begin(),t.end());out.insert(t);return;}
  c[a]--;
  for(int b=(a==last?max(a,minb):a);b<25;b++)if(c[b]){
   c[b]--;if(a+b)cur.push_back(a+b);go(a,b);if(a+b)cur.pop_back();c[b]++;
  }
  c[a]++;
 };go(-1,0);return vector<B>(out.begin(),out.end());
}
void precompute(string filename){
 ifstream f(filename);assert(f);string l;map<B,int> xi,yi;
 while(getline(f,l)){
  auto i=l.find(':'),j=l.find(':',i+1);B x,y;
  for(auto [str,dst]:{pair{l.substr(i+1,j-i-1),&x},pair{l.substr(j+1),&y}}){
   istringstream ss(str);string tok;while(ss>>tok)dst->push_back(stoi(tok));
  }
  if(!xi.count(x)){xi[x]=xps.size();xps.push_back(x);}
  if(!yi.count(y)){yi[y]=yps.size();yps.push_back(y);}
  assert(xps.size()<=300&&yps.size()<=300);allowed[xi[x]].set(yi[y]);
 }
 for(int side=0;side<2;side++){
  auto &ps=side?yps:xps;auto &m=side?ym:xm;
  for(int j=0;j<(int)ps.size();j++)m[5][ps[j]].set(j);
  for(int k=5;k>=1;k--)for(auto const&[p,bits]:m[k])for(auto const&q:coarsen(p,1<<k))m[k-1][q]|=bits;
 }
 // x-coarsening bitsets become the union of compatible final y profiles.
 for(auto&m:xm)for(auto&[p,bits]:m){bitset<300> b;for(int i=0;i<(int)xps.size();i++)if(bits[i])b|=allowed[i];bits=b;}
 cout<<"PROFILE TYPES "<<xps.size()<<" "<<yps.size()<<" COARSEN ";
 for(int k=0;k<6;k++)cout<<xm[k].size()<<","<<ym[k].size()<<" ";cout<<endl;
}
struct Lift{B p;uint16_t mask;};
template<class F> void lifts(V const&old,int residue,int k,bool side,F fn){
 int N=old.size();V s(N),h(N),v(2*N);
 function<void(int,int)> go=[&](int i,int sum){
  if(i==N){
   if((sum-residue)%4)return;
   for(int j=0;j<N;j++){v[j]=(old[j]+s[j])/2;v[j+N]=(old[j]-s[j])/2;}
   auto p=prof(v);auto &m=side?ym[k]:xm[k];auto it=m.find(p);if(it==m.end())return;
   h=s;fw(h);fn(v,h,it->second);return;
  }
  for(int a=-old[i];a<=old[i];a+=2){s[i]=a;go(i+1,sum+a);}
 };go(0,0);
}
Key key(V const&h,V const&Z,bool need){
 Key k{0,0};int j=0;
 for(int i=0;i<(int)h.size();i++)if(Z[i]){
  int v=h[i];if(need){if(v==0||Z[i]%v)return {UINT64_MAX,UINT64_MAX};v=Z[i]/v;}
  if(v<-24||v>24)return {UINT64_MAX,UINT64_MAX};
  (j<8?k.a:k.b)|=uint64_t(v+24)<<(8*(j%8));j++;
 }return k;
}
uint16_t mask(V const&h,V const&Z){uint16_t m=0;for(int i=0;i<(int)h.size();i++)if(!Z[i]&&h[i])m|=1u<<i;return m;}
B encode(V const&x,V const&y){B b;for(int a:x)b.push_back(a);for(int a:y)b.push_back(a);return b;}
B canon(V const&x,V const&y){
 int N=x.size();B best=encode(x,y),q=best;
 for(int t=1;t<N;t++){for(int i=0;i<N;i++){q[i]=x[i^t];q[i+N]=y[i^t];}if(q<best)best=q;}
 return best;
}
bool solve(V const&Z,V const&bx,V const&by){
 unordered_set<B,BH> states{B{22,24}};
 for(int k=1;k<=5;k++){
  int N=1<<(k-1);V zz(Z.begin()+N,Z.begin()+2*N);unordered_set<B,BH> nxt;
  int sx=(22-2*bx[k-1])%4,sy=(24-2*by[k-1])%4;
  for(auto const&b:states){
   V x(b.begin(),b.begin()+N),y(b.begin()+N,b.end());
   unordered_map<Key,vector<Lift>,KH> table;
   lifts(y,sy,k,true,[&](V const&v,V const&h,auto const&bits){
    (void)bits;
    for(int i=0;i<N;i++)if(zz[i]&&(!h[i]||zz[i]%h[i]||abs(zz[i]/h[i])>22))return;
    B p(v.begin(),v.end());table[key(h,zz,false)].push_back({move(p),mask(h,zz)});
   });
   if(table.empty())continue;
   lifts(x,sx,k,false,[&](V const&v,V const&h,auto const&bits){
    auto it=table.find(key(h,zz,true));if(it==table.end())return;
    uint16_t m=mask(h,zz);
    for(auto const&r:it->second){
     if(m&r.mask)continue;
     V w(r.p.begin(),r.p.end());auto iy=ym[k].find(prof(w));assert(iy!=ym[k].end());
     if(!(bits&iy->second).any())continue;
     nxt.insert(canon(v,w));
    }
   });
  }
  cout<<" "<<nxt.size()<<flush;states.swap(nxt);
  if(states.empty()){cout<<endl;return false;}
  if(k==5){
   auto b=*states.begin();V x(b.begin(),b.begin()+32),y(b.begin()+32,b.end());fw(x);fw(y);
   assert(x[0]==22&&y[0]==24);
   for(int h=1;h<32;h++)assert(x[h]*y[h]==Z[h]);
   cout<<" WITNESS"<<endl;return true;
  }
 }
 return false;
}
int main(int argc,char**argv){
 bool test=argc>1&&string(argv[1])=="test";
 if(test){
  // Positive control obtained by projecting the literal order128 weighted witness.
  ofstream p("testprofiles44.txt");p<<"0 0 0 0 0 0 :";for(int i=0;i<22;i++)p<<" 1,0";p<<" :";for(int i=0;i<6;i++)p<<" 4,0";p<<"\n";p.close();
  precompute("testprofiles44.txt");V F(32);F[0]=F[16]=8;fw(F);
  V bx{0,0,0,0,1},by(5);cout<<"POSITIVE CONTROL:";assert(solve(F,bx,by));return 0;
 }
 precompute("profiles44.txt");assert(xps.size()==279&&yps.size()==275);
 const map<string,int> expected={{"10",12},{"11",101},{"ind",54}};
 for(string typ:{"10","11","ind"}){
  ifstream f("F44_"+typ+".txt");assert(f);int idx=0;V F(32);
  while(f>>F[0]){
   for(int j=1;j<32;j++)assert(bool(f>>F[j]));
   V Z=F;fw(Z);int sx=typ=="ind"?8:16,sy=typ=="10"?0:16;
   V H{0},bx,by;
   // Greedy choice of basis only changes order of the exact joins.
   for(int k=0;k<5;k++){
    int best=-1,score=-1;
    for(int h=1;h<32;h++){
     if(find(H.begin(),H.end(),h)!=H.end())continue;
     int sc=0;for(int g:H){int z=abs(Z[h^g]);if(z)sc+=100+z;}
     if(sc>score){best=h;score=sc;}
    }
    assert(best>0);int n=H.size();for(int i=0;i<n;i++)H.push_back(H[i]^best);
    bx.push_back(__builtin_parity(best&sx));by.push_back(__builtin_parity(best&sy));
   }
   V z(32);for(int i=0;i<32;i++)z[i]=Z[H[i]];
   cout<<typ<<" "<<idx++<<" :"<<flush;assert(!solve(z,bx,by));
  }
  assert(idx==expected.at(typ));
 }
 cout<<"PASS all 167 nonzero-XOR excess representatives"<<endl;
}
