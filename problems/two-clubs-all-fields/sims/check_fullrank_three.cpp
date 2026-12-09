// Exact independent binary orbit-pair census for the full-rank d=3 theorem.
// GF(2^m) built from a primitive polynomial by exhausting the nonzero cycle.
// No assumptions on T or V beyond dimension 3; no scattered/normal-form filter.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
using Space=array<int,7>;
struct Field {
  int m,Q,poly; vector<int> lg,exp;
  Field(int m):m(m),Q(1<<m),lg(Q),exp(2*(Q-1)) {
    assert(m>=3 && m<=14);
    for (int p=1;p<Q;p+=2) {
      fill(lg.begin(),lg.end(),-1); int x=1,n=0;
      for (;n<Q-1 && lg[x]==-1;n++) {
        lg[x]=n; exp[n]=x; x<<=1; if(x&Q)x^=Q|p;
      }
      if(n==Q-1 && x==1){poly=Q|p; for(int i=Q-1;i<2*(Q-1);i++)exp[i]=exp[i-(Q-1)];return;}
    } abort();
  }
  int mul(int a,int b)const{return a&&b?exp[lg[a]+lg[b]]:0;}
  int inv(int a)const{assert(a);return exp[Q-1-lg[a]];}
  int pow(int a,int n)const{return a?exp[(int64_t(lg[a])*n)%(Q-1)]:0;}
};
Space span(int a,int b) { Space s={1,a,b,1^a,1^b,a^b,1^a^b}; sort(s.begin(),s.end()); assert(s[0]); return s; }
Space canonical(const Field &F,const Space&s){Space best=s;for(int a:s){Space t;for(int i=0;i<7;i++)t[i]=F.mul(s[i],F.inv(a));sort(t.begin(),t.end());best=min(best,t);}return best;}
array<int,3> basis(const Space&s){int a=s[1],b=0;assert(s[0]==1);for(int x:s)if(x!=1&&x!=a&&x!=(a^1)){b=x;break;}assert(b);return {1,a,b};}
int rank(const Field &F,const vector<int>&xs){int piv[16]={},r=0;for(int x:xs)for(int j=F.m-1;j>=0&&x;j--)if(x&(1<<j)){if(piv[j])x^=piv[j];else{piv[j]=x;r++;break;}}return r;}
// Returns exact multiplication-relation basis as 9-bit masks.
vector<int> relations(const Field&F,const array<int,3>&V,const array<int,3>&W){int piv[16]={},tag[16]={};vector<int> R;for(int i=0;i<9;i++){int x=F.mul(V[i%3],W[i/3]),a=1<<i;for(int j=F.m-1;j>=0&&x;j--)if(x&(1<<j)){if(piv[j]){x^=piv[j];a^=tag[j];}else{piv[j]=x;tag[j]=a;break;}}if(!x)R.push_back(a);}return R;}
vector<int> rankone(){vector<int> out={0};for(int a=1;a<8;a++)for(int b=1;b<8;b++){int m=0;for(int i=0;i<3;i++)if(a&(1<<i))m|=b<<(3*i);out.push_back(m);}assert(out.size()==50);return out;}
bool avoids(const vector<int>&R,const vector<int>&low){int D=R.size();assert(D<=6);uint64_t seen=0;for(int a:low){int s=0;for(int j=0;j<D;j++)s|=(__builtin_parity(unsigned(a&R[j]))<<j);seen|=uint64_t(1)<<s;}return __builtin_popcountll(seen)<(1<<D);}
int main(int argc,char**argv){auto low=rankone();for(int k=1;k<argc;k++){int m=atoi(argv[k]);Field F(m);set<Space> all,orb;for(int a=2;a<F.Q;a++)for(int b=a+1;b<F.Q;b++)if(b!=(a^1))all.insert(span(a,b));for(const auto&s:all)orb.insert(canonical(F,s));long long expected_normal=((1LL<<(m-1))-1)*((1LL<<(m-2))-1)/3;assert(all.size()==size_t(expected_normal));vector<Space>S(orb.begin(),orb.end());vector<array<int,3>> B;for(auto&s:S)B.push_back(basis(s));vector<int> pred(S.size()),got(S.size());int predn=0;for(size_t i=0;i<S.size();i++){bool sub3=m%3==0,sub4=m%4==0;for(int a:S[i]){sub3 &= F.pow(a,8)==a; sub4 &= F.pow(a,16)==a;}pred[i]=sub3||sub4;predn+=pred[i];}assert(predn==(m%3==0)+(m%4==0));long long pairs=0,misspairs=0;long long dims[7]={};for(size_t i=0;i<B.size();i++)for(size_t j=0;j<B.size();j++){auto R=relations(F,B[i],B[j]);dims[R.size()]++;if(avoids(R,low)){got[i]=1;misspairs++;}pairs++;}assert(got==pred);cout<<"m="<<m<<" primitive_poly="<<F.poly<<" normalized_spaces="<<all.size()<<" scalar_orbits="<<S.size()<<" all_pairs="<<pairs<<" avoiding_pairs="<<misspairs<<" radius_m_minus_1="<<predn<<" relation_dims=";for(int d=0;d<=6;d++)if(dims[d])cout<<d<<":"<<dims[d]<<",";cout<<" PASS\n"<<flush;}}
