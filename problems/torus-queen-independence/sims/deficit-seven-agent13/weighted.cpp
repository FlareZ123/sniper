#define main seven_main
#include "extension.cpp"
#undef main
// Uses the same exact finite-field Basis and geometry. No local-rank precomputation needed.
struct WGroup{int l,mask,mass;};
vector<WGroup> groups(const vector<int>& A,const vector<int>& w){
 int mask[325]={},mass[325]={};for(size_t i=0;i<A.size();i++)for(int l:line[A[i]]){mask[l]|=1<<i;mass[l]+=w[i];}
 vector<WGroup> v;for(int l=0;l<325;l++)if(mask[l])v.push_back({l,mask[l],mass[l]});return v;
}
int nullity_of(Basis& B,const vector<WGroup>& v,int d,int heavy=0,int omit=-1){vector<int> undo;int ct=0;for(auto g:v)if(g.l!=omit&&(heavy==0||__builtin_popcount(g.mask)>1||(g.mask&heavy))){ct++;for(int c=0;c<d;c++)B.add(d*g.l+c,undo);}int ans=d*ct-B.rank;B.undo(undo);assert(ans>=0);return ans;}
bool pairworks(const vector<WGroup>& g,int k,int heavy,int maxmass,const vector<int>& notzero){
 for(int i=0;i<k;i++)for(int j=i+1;j<k;j++){int keep=(1<<i)|(1<<j);if(heavy&~keep)continue;bool ok=true;for(auto h:g)if(!(h.mask&keep)&&(h.mass>maxmass||(h.mass==3&&find(notzero.begin(),notzero.end(),h.l)!=notzero.end()))){ok=false;break;}if(ok)return true;}return false;
}
int main(int argc,char**argv){assert(argc==8);init();Basis b2(argv[1]),b3(argv[2]);int k=atoi(argv[3]),begin=atoi(argv[5]),end=atoi(argv[6]);assert(k==4||k==5||k==6||k==7);ifstream in(argv[4]);assert(in);vector<vector<int>> A;vector<int>a(k);if(k==7){string s;while(getline(in,s)){if(s.rfind("UNHIT ",0)!=0)continue;istringstream f(s);string word;int idx;f>>word>>idx;for(int& x:a)assert(bool(f>>x));A.push_back(a);}}
 else while(in>>a[0]){for(int j=1;j<k;j++)assert(bool(in>>a[j]));A.push_back(a);}if(end<0)end=A.size();assert(begin>=0&&end<=int(A.size())&&begin<end);
 vector<vector<int>> profiles;
 if(k==4)profiles={{1,2,2,2}};
 if(k==5)profiles={{1,1,1,2,2},{1,1,1,1,3}};
 if(k==6)profiles={{1,1,1,1,1,2}};
 if(k==7)profiles={{1,1,1,1,1,1,1}};
 long long supports=0,profiles_n=0,exc=0,restr=0,bad2=0,cubic=0,cubicfail=0,bad3=0,full3=0,partial3=0;map<int,long long>hist;
 for(int n=begin;n<end;n++){a=A[n];supports++;vector<int>ones(k,1);auto g0=groups(a,ones);int df=k==7?0:nullity_of(b2,g0,3)-6*k;assert(df>=0);hist[df]++;if(df)exc++;
 for(auto w:profiles)do{profiles_n++;auto g=groups(a,w);int heavy=0,large=0;for(int i=0;i<k;i++){if(w[i]>1)heavy|=1<<i;if(w[i]>2)large|=1<<i;}
  if(df){restr++;int q=nullity_of(b2,g,3,heavy)-6*__builtin_popcount(heavy);assert(q>=0);if(q){bad2++;printf("BAD2 %d %d",n,q);for(int x:a)printf(" %d",x);printf(" w");for(int x:w)printf(" %d",x);puts("");continue;}}
  // Retain every heavy fiber if possible and cancel the singletons with first and second moments.
  if(pairworks(g,k,heavy,2,{}))continue;
  // When all fibers have mass <=2, every double is itself reconstructed, so it need not be retained.
  if(!large&&pairworks(g,k,0,2,{}))continue;
  assert(!large);cubic++;vector<WGroup> residual;for(auto h:g)if(h.mass>=3)residual.push_back(h);int nullity=nullity_of(b3,residual,4);vector<int> notzero;
  if(nullity){cubicfail++;for(auto h:residual)if(h.mass==3&&nullity_of(b3,residual,4,0,h.l)<nullity)notzero.push_back(h.l);}
  if(pairworks(g,k,0,3,notzero)){if(nullity)partial3++;else full3++;continue;}
  bad3++;printf("BAD3 %d %d",n,nullity);for(int x:a)printf(" %d",x);printf(" w");for(int x:w)printf(" %d",x);printf(" groups");for(auto h:residual)printf(" (%d,%d,%d)",h.l,h.mask,h.mass);puts("");
 }while(next_permutation(w.begin(),w.end()));}
 printf("DONE %d %d %d %lld %lld %lld %lld %lld %lld %lld %lld %lld %lld\n",k,begin,end,supports,profiles_n,exc,restr,bad2,cubic,cubicfail,bad3,full3,partial3);for(auto[h,c]:hist)printf("HIST %d %lld\n",h,c);
}
