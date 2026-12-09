// Exact finite cover for balanced odd-weight tree/unicyclic reservoirs.
// C++20, no external dependencies. See im-results/weighted-unicyclic-agent27.md.
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <fstream>
#include <functional>
#include <iostream>
#include <stdexcept>
#include <tuple>
#include <unordered_set>
#include <vector>
using namespace std;
using U = uint64_t;
void check(bool x,const char* why){if(!x)throw runtime_error(why);}
int weight(int g,int d,int a){
  // g = ambient degree parity, d = reservoir degree, a = offset mod 4.
  for(int w=0;w<2;w++){
    int D=2*w+g,lo=D-d/2-((d%2||g)?1:0);
    if((a-lo+8)%4<=1)return w;
  }
  throw runtime_error("offset weight");
}
struct S{int x,y,w;}; // two cavity masks and total weight parity
bool sub(S a,S b){return a.w==b.w&&(a.x&b.x)==a.x&&(a.y&b.y)==a.y;}
bool fre(S a){return popcount(unsigned(a.x))>=2&&popcount(unsigned(a.y))>=2;}
bool common(S a){return ((a.x&5)&&(a.y&5))||((a.x&10)&&(a.y&10));}
vector<int> calc(const vector<S>& A,int a,int nb){
  int k=A.size();vector<int>B(nb);
  for(int x=0;x<(1<<k);x++){
    int z=(a+popcount(unsigned(x)))%4;
    for(int b=0;b<nb;b++){
      bool ok=true;
      for(int j=0;j<k;j++){
        int q=x>>j&1,m=q?A[j].y:A[j].x;
        if(!(m&~(1<<((z+b-q+4)%4)))){ok=false;break;}
      }
      if(ok)B[b]|=1<<z;
    }
  }
  return B;
}
int rot(int m,int b){return ((m<<b)|(m>>(4-b)))&15;}
int parity_options(const vector<int>& B,int c,bool cycle){
  int m=c?10:5;
  return ((rot(B[0],0)&m)&&(rot(B[2],2)&m)?1:0)
       | ((rot(B[1],1)&m)&&(cycle||(rot(B[3],3)&m))?2:0);
}
template<class F> void multisets(const vector<S>&L,int k,F f){
  vector<S>A;
  function<void(int,int,int)>dfs=[&](int left,int start,int w){
    if(!left){f(A,w);return;}
    for(int i=start;i<int(L.size());i++){
      A.push_back(L[i]);dfs(left-1,i,w^L[i].w);A.pop_back();
    }
  };
  dfs(k,0,0);
}
void local_checks(){
  vector<S>L;
  for(int u=0;u<4;u++)for(int v=0;v<4;v++)if(u%2==v%2)L.push_back({1<<u,1<<v,0});
  long n=0;
  for(int k=0;k<=4;k++)multisets(L,k,[&](const vector<S>&A,int){
    auto B=calc(A,0,4);
    if(k==2||k==4)check(common({B[0],B[1],0}),"odd-tree invariant");
    for(int c=0;c<2;c++)check(parity_options(B,c,false)!=0,"core parity option");
    n++;
  });
  long m=0;
  for(int k=1;k<=4;k++)multisets(L,k-1,[&](vector<S>A,int){
    A.push_back({15,15,0});auto B=calc(A,0,4);
    for(int b=0;b<4;b++)check((B[b]&5)&&(B[b]&10),"free-child propagation");
    m++;
  });
  cout<<"local multisets "<<n<<" free-child multisets "<<m<<" PASS\n";
}
vector<S> trees(int g){
  vector<S>L;
  auto cover=[&](S a){return fre(a)||any_of(L.begin(),L.end(),[&](S b){return sub(b,a);});};
  auto add=[&](S a){
    check(common(a),"tree state common parity");
    if(cover(a))return false;
    erase_if(L,[&](S b){return sub(a,b);});L.push_back(a);return true;
  };
  for(int a=0;a<4;a++)add({1<<a,1<<a,weight(g,1,a)});
  for(;;){
    auto old=L;bool changed=false;
    for(int k:{2,4})multisets(old,k,[&](const vector<S>&A,int w){
      for(int a=0;a<4;a++){
        auto B=calc(A,a,2);changed|=add({B[0],B[1],w^weight(g,k+1,a)});
      }
    });
    if(!changed)break;
  }
  long checks=0,rootChecks=0;
  for(int a=0;a<4;a++){check(cover({1<<a,1<<a,weight(g,1,a)}),"leaf coverage");checks++;}
  for(int k:{2,4})multisets(L,k,[&](const vector<S>&A,int w){
    for(int a=0;a<4;a++){
      auto B=calc(A,a,2);check(cover({B[0],B[1],w^weight(g,k+1,a)}),"tree closure");checks++;
    }
  });
  for(int k:{1,3})multisets(L,k,[&](const vector<S>&A,int w){
    for(int a=0;a<4;a++)if((w^weight(g,k,a))==1){
      check(calc(A,a,1)[0]!=0,"odd-weight tree root");rootChecks++;
    }
  });
  cout<<"g="<<g<<" tree states "<<L.size()<<" closure checks "<<checks<<" root checks "<<rootChecks<<" PASS\n";
  return L;
}
struct C{int x,y,z,p,w;}; // final-total masks for cycle bits 0,1,2; branch parity and weight
bool subc(C a,C b){return a.p==b.p&&a.w==b.w&&(a.x&b.x)==a.x&&(a.y&b.y)==a.y&&(a.z&b.z)==a.z;}
vector<C> core(int g,const vector<S>&L){
  vector<C>T;
  auto cover=[&](C a){return any_of(T.begin(),T.end(),[&](C b){return subc(b,a);});};
  auto visit=[&](auto f){
    for(int k=0;k<=4;k++)multisets(L,k,[&](const vector<S>&A,int w){
      for(int a=0;a<4;a++){
        auto B=calc(A,a,3);int p=parity_options(B,0,true),q=parity_options(B,1,true);
        check(p&&q,"cycle parity option");
        if(p==3||q==3)f(true,C{});
        else f(false,C{B[0],rot(B[1],1),rot(B[2],2),k%2,w^weight(g,k+2,a)});
      }
    });
  };
  visit([&](bool flex,C a){if(!flex&&!cover(a)){erase_if(T,[&](C b){return subc(a,b);});T.push_back(a);}});
  long flex=0,rigid=0;
  visit([&](bool f,C a){if(f)flex++;else{rigid++;check(cover(a),"cycle type coverage");}});
  cout<<"g="<<g<<" cycle types "<<T.size()<<" flexible "<<flex<<" rigid "<<rigid<<" PASS\n";
  return T;
}
U trans(C c){
  int ms[3]={c.x,c.y,c.z};U r=0;
  for(int i=0;i<8;i++)for(int j=0;j<8;j++)
    if(i%4!=j%4&&(ms[i/4+j/4]>>(j%4)&1))r|=U(1)<<(8*i+j);
  return r;
}
U mul(U a,U b){
  U c=0;
  for(int i=0;i<8;i++){
    unsigned x=(a>>(8*i))&255,y=0;
    while(x){int j=countr_zero(x);x&=x-1;y|=(b>>(8*j))&255;}
    c|=U(y)<<(8*i);
  }
  return c;
}
array<unsigned,8> columns(U b){
  array<unsigned,8> c{};
  for(int i=0;i<8;i++)for(int j=0;j<8;j++)if(b>>(8*i+j)&1)c[j]|=1u<<i;
  return c;
}
// Independently arranged literal row-column Boolean product for replay.
U mul2(U a,const array<unsigned,8>&c){
  U r=0;
  for(int i=0;i<8;i++)for(int j=0;j<8;j++)if(((a>>(8*i))&255)&c[j])r|=U(1)<<(8*i+j);
  return r;
}
struct State{U m;int p,w,phase,odd;bool live;};
struct Bucket{array<vector<int>,65> bypop;unordered_set<U> seen;};
void cycles(int g,const vector<C>&T){
  vector<U>M;vector<array<unsigned,8>>cols;
  for(C t:T){M.push_back(trans(t));cols.push_back(columns(M.back()));}
  U diag=0;for(int i=0;i<8;i++)diag|=U(1)<<(9*i);
  vector<State>st;Bucket ac[2][2][2][5];long attempts=0,distinct=0,live=0;
  auto push=[&](U m,int p,int w,int phase,int odd){
    attempts++;auto &buck=ac[p][w][odd][phase];
    if(!buck.seen.insert(m).second)return;
    distinct++;int pc=popcount(m);
    for(int k=0;k<=pc;k++)for(int i:buck.bypop[k])if((st[i].m&m)==st[i].m)return;
    for(int k=pc;k<=64;k++){
      auto &v=buck.bypop[k];size_t j=0;
      for(int i:v){if((st[i].m&m)==m){st[i].live=false;live--;}else v[j++]=i;}
      v.resize(j);
    }
    buck.bypop[pc].push_back(st.size());st.push_back({m,p,w,phase,odd,true});live++;
  };
  for(int j=0;j<int(T.size());j++)push(M[j],T[j].p,T[j].w,1,1);
  for(size_t i=0;i<st.size();i++){
    auto s=st[i];if(!s.live)continue;
    for(int j=0;j<int(T.size());j++)push(mul(s.m,M[j]),s.p^T[j].p,s.w^T[j].w,min(4,s.phase+1),s.odd^1);
  }
  // Do not trust the discovery cache in the verification pass.
  for(int p=0;p<2;p++)for(int w=0;w<2;w++)for(int odd=0;odd<2;odd++)for(int ph=1;ph<=4;ph++)ac[p][w][odd][ph].seen.clear();
  long verified=0,unique=0;
  auto cover=[&](U m,int p,int w,int phase,int odd){
    verified++;auto &buck=ac[p][w][odd][phase];
    if(!buck.seen.insert(m).second)return;
    unique++;
    for(int k=0;k<=popcount(m);k++)for(int i:buck.bypop[k])if((st[i].m&m)==st[i].m)return;
    throw runtime_error("uncovered cycle relation");
  };
  for(int j=0;j<int(T.size());j++)cover(M[j],T[j].p,T[j].w,1,1);
  vector<tuple<int,int,int,int,U>> cert;
  for(auto s:st)if(s.live){
    if(s.phase==4&&!s.odd&&!s.p&&s.w)check((s.m&diag)!=0,"bad odd-weight even cycle");
    cert.emplace_back(s.p,s.w,s.phase,s.odd,s.m);
    for(int j=0;j<int(T.size());j++)cover(mul2(s.m,cols[j]),s.p^T[j].p,s.w^T[j].w,min(4,s.phase+1),s.odd^1);
  }
  sort(cert.begin(),cert.end());
  ofstream out("weighted_cycle_cover_"+to_string(g)+".tsv");
  check(bool(out),"certificate output");
  for(auto [p,w,ph,odd,m]:cert)out<<p<<' '<<w<<' '<<ph<<' '<<odd<<' '<<m<<'\n';
  check(bool(out),"certificate output complete");
  cout<<"g="<<g<<" cycle states "<<live<<" insertions "<<st.size()<<" attempts "<<attempts<<" distinct "<<distinct<<" replay "<<verified<<" unique "<<unique<<" PASS\n";
}
int main(){
  local_checks();
  for(int g=0;g<2;g++){auto L=trees(g);auto T=core(g,L);cycles(g,T);}
  cout<<"WEIGHTED UNICYCLIC CERTIFICATE PASS\n";
}
