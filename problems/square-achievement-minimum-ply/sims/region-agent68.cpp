#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <unordered_map>
#include <vector>
using namespace std;
using U=uint64_t;
int R,N; U all; vector<U> sq,forbid;
U bit(int i){assert(0<=i&&i<N);return U(1)<<i;}
int pc(U x){return __builtin_popcountll(x);}
int ct(U x){assert(x);return __builtin_ctzll(x);}
int id(int i,int j){return i*R+j;}
struct Key{U x,o;int r;bool operator==(const Key&k)const{return x==k.x&&o==k.o&&r==k.r;}};
struct Hash{size_t operator()(const Key&k)const{return k.x*0x9e3779b97f4a7c15ULL^(k.o*0xbf58476d1ce4e5b9ULL)^k.r;}};
void init(int side){R=side;N=R*R;all=(U(1)<<N)-1;sq.clear();forbid.clear();
  for(int i=0;i<R;i++)for(int j=0;j<R;j++)for(int d=1;i+d<R&&j+d<R;d++)sq.push_back(bit(id(i,j))|bit(id(i,j+d))|bit(id(i+d,j))|bit(id(i+d,j+d)));
  for(int i=0;i<2*R-1;i++)for(int j=0;j<2*R-1;j++)for(int d=1;i+d<2*R-1&&j+d<2*R-1;d++){
    U p=0;for(int x:{i,i+d})for(int y:{j,j+d})if(x<R&&y<R)p|=bit(id(x,y));if(pc(p)==2)forbid.push_back(p);
  }
  sort(forbid.begin(),forbid.end());forbid.erase(unique(forbid.begin(),forbid.end()),forbid.end());
  assert(forbid.size()==(R==6?70:112));
}
struct Sol{
  U A;bool outer;long long calls=0;unordered_map<Key,bool,Hash> memo;
  Sol(U a,bool o=false):A(a),outer(o){}
  U threat(U x,U o){U m=0;for(U s:sq)if(!(s&o)&&pc(s&x)==3)m|=s&~x;return m;}
  bool won(U x){for(U s:sq)if((s&x)==s)return true;return false;}
  bool win(U x,U o,int r){
    if(!r||won(o))return false;
    if(threat(x,o)&A)return true;
    if(r==1)return false;
    Key k{x,o,r};if(auto it=memo.find(k);it!=memo.end())return it->second;calls++;
    if(outer)for(U p:forbid)if((p&o)==p)return memo[k]=false;
    U d=threat(o,x);if(pc(d)>1||(d&~A))return memo[k]=false;
    U cand=0;for(U s:sq)if(!(s&o)&&pc(s&x)==2){U m=s&~x;if(!(m&~A))cand|=m;}
    if(d)cand&=d;
    while(cand){U z=cand&-cand;cand^=z;U t=threat(x|z,o);if(t&~A)continue;
      if(pc(t)>=2||(t&&win(x|z,o|t,r-1)))return memo[k]=true;
    }
    return memo[k]=false;
  }
  bool root(int a,int h){
    if(!(A&bit(a)))return false;
    for(int z=0;z<N;z++)if(z!=a){bool ok=false;
      for(U m=A&~(bit(a)|bit(z));m&&!ok;m&=m-1){int c=ct(m);bool yes=true;U x=bit(a)|bit(c);
        for(int d=0;d<N&&yes;d++)if(d!=a&&d!=z&&d!=c)yes=win(x,bit(z)|bit(d),h-2);
        if(yes)ok=true;
      }
      if(!ok)return false;
    }
    return true;
  }
};
U region(){if(R==6){U p=0;for(int i=0;i<5;i++)for(int j=0;j<5;j++)p|=bit(id(i,j));for(int i:{0,2,4})p|=bit(id(i,5))|bit(id(5,i));return p;}return all^bit(0)^bit(R-1)^bit(N-R)^bit(N-1);}
int fixed(int z){int a=(R-1)/2;if(z<0)return id(a,a+1);int i=z/R,j=z%R;
  if(R==6){if(i==1&&(j==2||j==3))return id(3,2);if(i==2&&j==3)return id(2,1);if(i==3&&(j==2||j==3))return id(1,2);return id(2,3);}
  if((i==1&&(j==1||j==3||j==4))||(i==4&&(j==3||j==4))||(i==5&&j==4))return id(2,3);
  if((i==2||i==5)&&j==3)return id(4,3);
  if((i==2&&j==4)||(i==3&&(j==1||j==4))||(i==5&&j==1))return id(3,2);
  return id(3,4);
}
int adaptive(int z){int a=(R-1)/2;if(z<0)return id(a+1,a);int x=z/R-a,y=z%R-a;bool row=abs(x)>=abs(y);int v=row?x:y;
  int step=(R==7&&abs(v)==2?1:-1)*(v>0?1:-1);return id(a,a)+step*(row?R:1);
}
void uniform(int h){U A=region();int a=id((R-1)/2,(R-1)/2);
  for(int mode=0;mode<2;mode++){Sol local(A),outer(A,true);int inner=0,one=0;
    for(int z=-1;z<N;z++)if(z!=a){int c=mode?adaptive(z):fixed(z);assert((A&bit(c))&&c!=z&&c!=a);U x=bit(a)|bit(c);
      for(int d=-1;d<N;d++)if(d!=a&&d!=c&&d!=z){if(z<0||d<0){assert(outer.win(x,bit(max(z,d)),h-2));one++;}else{assert(local.win(x,bit(z)|bit(d),h-2));inner++;}}
    }
    assert(inner==(N-1)*(N-3)&&one==2*N-3);
    cout<<"uniform R="<<R<<" mode="<<mode<<" inner="<<inner<<" one="<<one<<" calls="<<local.calls+outer.calls<<endl;
  }
  // Both-outside lines: use the down opening; transpose for the right opening.
  for(int tr=0;tr<2;tr++)for(int which=0;which<2;which++){
    auto t=[&](int i,int j){if(tr)swap(i,j);return bit(id(i+R-6,j+R-6));};
    U x=t(2,2)|t(3,2),o=0;Sol s(A,true);
    vector<U> moves=which?vector<U>{t(2,1),t(2,3),t(1,2)}:vector<U>{t(3,1),t(4,2),t(3,3)};
    vector<U> holes=which?vector<U>{t(3,1),t(3,3),t(1,1)|t(1,3)}:vector<U>{t(2,1),t(4,1),t(2,3)|t(4,3)};
    assert(!(x&~A));for(int k=0;k<3;k++){assert(!(moves[k]&(x|o|~A)));x|=moves[k];assert(s.threat(x,o)==holes[k]&&!(holes[k]&~A));assert(!s.threat(o,x));if(k<2)o|=holes[k];for(U f:forbid)assert((f&o)!=f);}
  }
}
void minimum(int h,U expected,int expectedExtra){int wins=0;U must=0;int a=id((R-1)/2,(R-1)/2);
  for(int i=0;i<=(R-1)/2;i++)for(int j=i;j<=(R-1)/2;j++){
    int p=id(i,j);Sol s(all);bool w=s.root(p,h);cout<<"root R="<<R<<" h="<<h<<" "<<i<<","<<j<<" "<<w<<" calls="<<s.calls<<endl;
    if(w){assert(p==a);wins++;}
  }
  assert(wins==1);must=bit(a);for(int z=0;z<N;z++)if(z!=a){Sol s(all^bit(z));if(!s.root(a,h))must|=bit(z);}
  assert(must==expected);cout<<"mandatory R="<<R<<" h="<<h<<" count="<<pc(must)<<" mask="<<must<<endl;
  vector<U> v;for(U q=all^must;q;q&=q-1)v.push_back(q&-q);
  for(int k=0;k<=expectedExtra;k++){int found=0,tested=0;for(U u=0;u<(U(1)<<v.size());u++)if(pc(u)==k){U reg=must;for(int j=0;j<(int)v.size();j++)if(u&(U(1)<<j))reg|=v[j];Sol s(reg);tested++;if(s.root(a,h)){assert(reg==region());found++;}}
    assert(found==(k==expectedExtra?1:0));cout<<"minimum R="<<R<<" h="<<h<<" extra="<<k<<" tested="<<tested<<" wins="<<found<<endl;
  }
}
int main(){init(6);uniform(9);minimum(9,region(),0);minimum(18,22540187615ULL,2);init(7);uniform(8);minimum(8,region(),0);cout<<"ALL PASS"<<endl;}
