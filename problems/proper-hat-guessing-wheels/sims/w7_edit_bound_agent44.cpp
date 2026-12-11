// Exact bounded-edit exclusion. See im-results/w7-edit-distance-agent44.md.
#define main oldmain
#include "w7_edit_search_agent44.cpp"
#undef main
#include <climits>
struct Repair {
 Search&s; ofstream enumeration; vector<int> seed;vector<uint8_t> fixed,forbid;vector<int> mark;
 uint64_t nodes=0,dead=0,packed=0,covercap=0,leaves=0,limit;bool incomplete=false;int stamp=0,rootpack=0;uint64_t branchCount=0;chrono::steady_clock::time_point start;int seconds;
 Repair(Search&S,uint64_t l,int sec):s(S),seed(s.sol),fixed(s.nv),forbid(s.nv*8),mark(s.nv*8),limit(l),seconds(sec){start=chrono::steady_clock::now();}
 bool viable(int l)const{return !fixed[l/8]&&!forbid[l]&&s.sol[l/8]!=l%8;}
 bool dfs(int depth,int budget){
  nodes++;if(nodes%10000==0&&(nodes>=limit||chrono::duration_cast<chrono::seconds>(chrono::steady_clock::now()-start).count()>=seconds)){incomplete=true;return false;}
  if(s.unsat.empty()){leaves++;if(!enumeration.is_open())return true;enumeration<<depth;for(int v=0;v<s.nv;v++)if(fixed[v])enumeration<<" "<<v*8+s.sol[v];enumeration<<"\n";return false;}if(depth>=budget){dead++;return false;}int rem=budget-depth;
  array<vector<int>,15> bins;int pivot=-1,minn=15;int maxmake=0;
  for(int j:s.unsat){int n=0;for(int l:s.C[j].l)if(viable(l)){n++;maxmake=max(maxmake,(int)s.makes[l]);}if(n==0){dead++;return false;}bins[n].push_back(j);if(n<minn){minn=n;pivot=j;}}
  if((int)s.unsat.size()>rem*maxmake){covercap++;return false;}
  stamp++;int np=0;for(int n=1;n<=14;n++)for(int j:bins[n]){bool ok=true;for(int l:s.C[j].l)if(viable(l)&&mark[l]==stamp){ok=false;break;}if(!ok)continue;for(int l:s.C[j].l)if(viable(l))mark[l]=stamp;if(++np>rem){packed++;if(depth==0)rootpack=np;return false;}}
  if(depth==0)rootpack=np;
  vector<int> cand;for(int l:s.C[pivot].l)if(viable(l))cand.push_back(l);sort(cand.begin(),cand.end(),[&](int a,int b){auto da=s.delta(a),db=s.delta(b);return da!=db?da<db:a<b;});
  // Branches partition possible completions by their first satisfied pivot literal.
  int count=0;for(int l:cand){int v=l/8,old=v*8+seed[v];assert(!fixed[v]&&s.sol[v]==seed[v]);fixed[v]=1;s.move(l);branchCount++;
   if(dfs(depth+1,budget))return true;
   s.move(old);fixed[v]=0;forbid[l]=1;count++;if(incomplete)break;
  }
  for(int i=0;i<count;i++)forbid[cand[i]]=0;
  return false;
 }
};
int main(int argc,char**argv){if(argc<5){cerr<<"usage repair mask bound maxnodes seconds [hubmask] [enumeration_output]\n";return 2;}Search s(stoi(argv[1]),44);s.build(argc>5?stoi(argv[5]):255);int b=stoi(argv[2]);Repair q(s,stoull(argv[3]),stoi(argv[4]));if(argc>6){q.enumeration.open(argv[6]);assert(q.enumeration.is_open());}bool yes=q.dfs(0,b);cerr<<"bound "<<b<<" result "<<(yes?"SAT":q.incomplete?"INCOMPLETE":q.enumeration.is_open()?"ENUM_COMPLETE":"UNSAT")<<" nodes "<<q.nodes<<" branches "<<q.branchCount<<" rootpack "<<q.rootpack<<" zero/leafprune "<<q.dead<<" packprune "<<q.packed<<" leaves "<<q.leaves<<" capprune "<<q.covercap<<"\n";if(yes){s.best=s.sol;s.bestscore=s.unsat.size();s.save("repair_solution.txt");}}
