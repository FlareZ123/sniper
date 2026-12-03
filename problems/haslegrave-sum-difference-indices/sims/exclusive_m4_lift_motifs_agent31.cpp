// Reuse the exact motif DFS with a restricted cycle-basis length.
// argv: palette file, planar flag, cycle bound, id list ("-" for all).
#define main earlier_motif_main
#include "exclusive_m4_motifs_agent31.cpp"
#undef main
int main(int argc,char**argv){auto ps=readp(atoi(argv[2]),argv[1]);int lim=atoi(argv[3]);auto all=known();vector<Graph>gs;for(auto&g:all)if(g.connected&&short_rank(g,lim)==g.m-g.n+1)gs.push_back(g);vector<int> ids;if(string(argv[4])=="-"){for(int i=0;i<(int)ps.size();i++)ids.push_back(i);}else{ifstream f(argv[4]);assert(f);int i;while(f>>i)ids.push_back(i);}
 int ns=0,nu=0,nt=0;ull nodes=0;for(int k:ids){int res=1,where=-1;ull nn=0;for(int t=0;t<(int)gs.size();t++){Search s(gs[t],ps.at(k),500000);int z=s.run();nn+=s.nodes;if(z==0){res=0;where=t;break;}if(z==-1)res=-1;}nodes+=nn;ns+=res==1;nu+=res==0;nt+=res==-1;cout<<k<<" "<<res<<" "<<where<<" "<<nn<<"\n";}
 cerr<<"FINAL SAT="<<ns<<" UNSAT="<<nu<<" TIME="<<nt<<" nodes="<<nodes<<endl;
}
