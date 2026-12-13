// Exact cost-30 opposite-shore membership catalogue from normalized
// fixed-colour rectangle packings through cost16. Group by overload mask;
// exact-two-outside masks remain independent conditional on common D.
#include <bits/stdc++.h>
using namespace std;using U=uint64_t;using Pat=pair<U,U>;
int pc(U x){return __builtin_popcountll(x);}
U perm(U m,const array<int,49>&p){U z=0;for(;m;m&=m-1)z|=1ull<<p[__builtin_ctzll(m)];return z;}
vector<array<int,49>> perms(int t){array<int,7>p;iota(p.begin(),p.end(),0);vector<array<int,49>>out;int sizes[]={3+t,2-t,2-t,t},cat[7],i=0;for(int j=0;j<4;j++)for(int k=0;k<sizes[j];k++)cat[i++]=j;do{bool ok=true;for(int a=0;a<7;a++)if(cat[a]!=cat[p[a]])ok=false;if(ok){array<int,49>a;for(int b=0;b<7;b++)for(int d=0;d<7;d++)a[7*b+d]=7*p[b]+p[d];out.push_back(a);}}while(next_permutation(p.begin(),p.end()));return out;}
U diagrect(int t){int both=3+t,only=2-t;U D=0;for(int b=0;b<7;b++)for(int d=0;d<7;d++)if(b<5&&(d<both||(d>=5&&d<5+only)))D|=1ull<<(7*b+d);assert(pc(D)==25);return D;}
struct Group{U O;vector<U>M;};
vector<Group> group(vector<Pat> v){sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());vector<Group>g;for(auto [O,M]:v){if(g.empty()||g.back().O!=O)g.push_back({O,{}});g.back().M.push_back(M);}return g;}
vector<Group> expanded(const vector<Pat>& v,int t){auto ps=perms(t);vector<Pat>a;for(auto [O,M]:v)for(auto&p:ps)a.emplace_back(perm(O,p),perm(M,p));return group(move(a));}
// All possible actual masks of forced extra hits, of size at most cap.
vector<U> extras(const vector<U>&m,U O,int cap){set<U>v;for(U M:m){U x=M&O;int n=pc(x);if(n>cap)continue;v.insert(x);if(!cap)break;}return vector<U>(v.begin(),v.end());}
int main(int argc,char**argv){string file=argc>1?argv[1]:"patterns16.bin";ifstream in(file,ios::binary);if(!in)return 2;vector<Pat>pat[3][17];for(int t=0;t<3;t++)for(int m=14;m<=16;m++){U n=0;in.read((char*)&n,8);if(!in)return 3;pat[t][m].resize(n);for(auto&p:pat[t][m]){in.read((char*)&p.first,8);in.read((char*)&p.second,8);}if(!in)return 3;}
 for(int t=0;t<3;t++){
  U D=diagrect(t);set<Pat> matrices;
  for(int m1=14;m1<=15;m1++){
   auto left=expanded(pat[t][m1],t);unordered_map<U,vector<int>>index;int maxin=0,minin=25;for(int i=0;i<(int)left.size();i++){U x=left[i].O&D;index[x].push_back(i);maxin=max(maxin,pc(x));minin=min(minin,pc(x));}
   for(int m2=m1;m1+m2<=30&&m2<=16;m2++){
    auto right=group(pat[t][m2]);int cap=30-m1-m2;long long lookups=0,matched=0,pairs=0;cerr<<"START "<<t<<" "<<m1<<" "<<m2<<" left "<<left.size()<<" right "<<right.size()<<" inside "<<minin<<".."<<maxin<<endl;
    for(auto&q:right){U need=D&~q.O,extra=D&q.O;int nn=pc(need);if(nn-cap>maxin)continue;
     auto check=[&](U inside,int nm,U missing){lookups++;auto it=index.find(inside);if(it==index.end())return;for(int j:it->second){auto&p=left[j];matched++;int rem=cap-nm;auto a=extras(p.M,q.O,rem);if(a.empty())continue;auto b=extras(q.M,p.O,rem);if(b.empty())continue;for(U x:a)for(U y:b){int ea=pc(x),eb=pc(y);if(ea+eb>rem)continue;if(ea+eb<rem){cerr<<"ERROR cost<30\n";abort();}pairs++;U u=p.O|x,w=q.O|y;
       for(U s=missing;;s=(s-1)&missing){U uu=u|s,ww=w|(missing^s);assert(pc(uu)+pc(ww)==30);matrices.insert({uu,ww});matrices.insert({ww,uu});if(!s)break;}
     }}};
     // Exact missing subset of D\q.O, then enumerate extra inside hits from
     // q.O intersect D. Every compatible p inside mask is visited once.
     auto addExtra=[&](auto&&self,U avail,U cur,int leftn,int nm,U missing)->void{int z=pc(cur);if(z>=minin)check(cur,nm,missing);if(!leftn)return;while(avail){U bit=avail&-avail;avail^=bit;self(self,avail,cur|bit,leftn-1,nm,missing);}};
     auto omit=[&](auto&&self,U avail,U miss,int nm)->void{U base=need^miss;int n=nn-nm;if(n<=maxin)addExtra(addExtra,extra,base,maxin-n,nm,miss);if(nm==cap)return;while(avail){U bit=avail&-avail;avail^=bit;self(self,avail,miss|bit,nm+1);}};omit(omit,need,0,0);
    }
    cerr<<"DONE "<<t<<" "<<m1<<" "<<m2<<" lookups "<<lookups<<" matched "<<matched<<" compatible "<<pairs<<endl;
   }
  }
  cerr<<"RAW "<<t<<" "<<matrices.size()<<endl;
  auto ps=perms(t);set<Pat>can;for(auto [u,w]:matrices){Pat best{u,w};for(auto&p:ps){Pat x{perm(u,p),perm(w,p)};if(x<best)best=x;}can.insert(best);}
  cout<<"TOTAL "<<t<<" matrices "<<can.size()<<"\n";for(auto [u,w]:can)cout<<"MAT "<<t<<" "<<u<<" "<<w<<"\n";
 }
}
